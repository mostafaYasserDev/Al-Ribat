import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_prayer_hero_card.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/theme/app_moods.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../projects/application/project_metadata_facade.dart';
import '../../settings/presentation/widgets/settings_action_sheet.dart';
import '../domain/reflection_entry.dart';
import 'widgets/apple_morph_route.dart';
import 'widgets/reflection_dialogs.dart';
import 'widgets/reflection_editor_widgets.dart';
import 'widgets/reflection_picker_sheets.dart';
import 'widgets/share_reflection_sheet.dart';

class ReflectionEditorScreen extends ConsumerStatefulWidget {
  const ReflectionEditorScreen({super.key, this.entry, this.initialMood});

  final ReflectionEntry? entry;
  final String? initialMood;

  static Future<void> open(
    BuildContext context, {
    ReflectionEntry? entry,
    String? initialMood,
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 16,
  }) {
    final sourceRect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push(
      AppleMorphRoute<void>(
        sourceRect: sourceRect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => ReflectionEditorScreen(
          entry: entry,
          initialMood: initialMood,
        ),
      ),
    );
  }

  @override
  ConsumerState<ReflectionEditorScreen> createState() =>
      _ReflectionEditorScreenState();
}

class _ReflectionEditorScreenState
    extends ConsumerState<ReflectionEditorScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  final _moreBtnKey = GlobalKey();
  final _moodBtnKey = GlobalKey();
  final _projectBtnKey = GlobalKey();
  final _bodyFocusNode = FocusNode();
  ReflectionEntry? _savedEntry;
  Timer? _autoSaveTimer;
  late bool _isPinned;
  late List<String> _selectedMoods;
  String? _linkedContextTitle;
  bool _isSaving = false;
  bool _didExit = false;
  bool _recordedSessionEdit = false;
  Future<void>? _activeSaveFuture;

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    _savedEntry = e;
    _titleController = TextEditingController(text: e?.title ?? '');
    _bodyController = TextEditingController(text: e?.text ?? '');
    _isPinned = e?.isPinned ?? false;
    _selectedMoods = e != null
        ? List<String>.from(e.moods)
        : (widget.initialMood != null ? [widget.initialMood!] : <String>[]);
    _linkedContextTitle = e?.linkedContextTitle;

    _titleController.addListener(_onTextChanged);
    _bodyController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (!mounted) return;
    setState(() {});
    _scheduleAutoSave();
  }

  void _scheduleAutoSave() {
    _autoSaveTimer?.cancel();
    if (!_hasChanges || !_hasContent) return;
    _autoSaveTimer = Timer(const Duration(milliseconds: 900), () {
      if (mounted && !_didExit) {
        _persistNow();
      }
    });
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    _titleController.removeListener(_onTextChanged);
    _bodyController.removeListener(_onTextChanged);
    _titleController.dispose();
    _bodyController.dispose();
    _bodyFocusNode.dispose();
    super.dispose();
  }

  int get _wordCount {
    final text = _bodyController.text.trim();
    if (text.isEmpty) return 0;
    return text.split(RegExp(r'\s+')).length;
  }

  void _applyStarterPrompt(String prompt) {
    HapticFeedback.selectionClick();
    _titleController.value = TextEditingValue(
      text: prompt,
      selection: TextSelection.collapsed(offset: prompt.length),
    );
    _bodyFocusNode.requestFocus();
  }

  bool get _hasContent {
    return _titleController.text.trim().isNotEmpty ||
        _bodyController.text.trim().isNotEmpty ||
        _selectedMoods.isNotEmpty;
  }

  bool get _moodsChanged {
    final original = _savedEntry?.moods ?? const <String>[];
    if (original.length != _selectedMoods.length) return true;
    return !original.every(_selectedMoods.contains);
  }

  bool get _hasChanges {
    final e = _savedEntry;
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    if (e == null) return _hasContent;
    return (e.title ?? '') != title ||
        e.text != body ||
        e.isPinned != _isPinned ||
        _moodsChanged ||
        e.linkedContextTitle != _linkedContextTitle;
  }

  Future<void> _persistNow() async {
    _autoSaveTimer?.cancel();
    if (_activeSaveFuture != null) {
      await _activeSaveFuture;
    }
    if (!_hasChanges || !_hasContent) return;

    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();

    if (mounted) setState(() => _isSaving = true);
    final completer = Completer<void>();
    _activeSaveFuture = completer.future;
    try {
      final notifier = ref.read(reflectionsProvider.notifier);
      final existing = _savedEntry;
      if (existing == null) {
        final prayerName =
            ref.read(dayStateProvider).currentPrayerPhase.arabicName;
        final created = await notifier.add(
          body,
          title: title,
          isPinned: _isPinned,
          moods: _selectedMoods,
          prayerPhaseName: prayerName,
          linkedContextTitle: _linkedContextTitle,
        );
        _savedEntry = created;
      } else {
        // Record at most one editHistory snapshot per editor session on existing notes.
        final shouldRecord = widget.entry != null && !_recordedSessionEdit;
        final updated = await notifier.updateReflection(
          existing,
          body,
          title: title,
          clearTitle: title.isEmpty,
          isPinned: _isPinned,
          newMoods: _selectedMoods,
          clearMood: _selectedMoods.isEmpty,
          linkedContextTitle: _linkedContextTitle,
          clearLinkedContext: _linkedContextTitle == null,
          recordHistory: shouldRecord,
        );
        if (shouldRecord) _recordedSessionEdit = true;
        _savedEntry = updated;
      }
    } finally {
      _activeSaveFuture = null;
      if (!completer.isCompleted) completer.complete();
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _saveAndExit() async {
    if (_didExit) return;
    _didExit = true;
    _autoSaveTimer?.cancel();

    if (_activeSaveFuture != null) {
      await _activeSaveFuture;
    }

    if (!_hasContent && widget.entry == null && _savedEntry != null) {
      // Auto-discard empty draft created in this session.
      await ref.read(reflectionsProvider.notifier).delete(_savedEntry!.id);
    } else if (_hasChanges && _hasContent) {
      await _persistNow();
      lightSuccessHaptic();
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _deleteAndExit() async {
    final existing = _savedEntry ?? widget.entry;
    if (existing == null) return;
    final confirmed = await ReflectionDialogs.confirmDelete(context);
    if (!confirmed || !mounted) return;
    _didExit = true;
    await ref.read(reflectionsProvider.notifier).delete(existing.id);
    lightSuccessHaptic();
    if (mounted) {
      appSnack(context, AppLocalizations.of(context).reflectionEditorDeleted);
      Navigator.of(context).pop();
    }
  }

  Future<void> _openMoodPicker() async {
    HapticFeedback.lightImpact();
    final picked = await showMoodPickerSheet(
      context,
      initialMoods: _selectedMoods,
      anchorKey: _moodBtnKey,
    );
    if (picked != null && mounted) {
      setState(() => _selectedMoods = picked);
      _persistNow();
    }
  }

  Future<void> _openProjectPicker(List<String> projectNames) async {
    HapticFeedback.lightImpact();
    final res = await showProjectPickerSheet(
      context,
      projectNames: projectNames,
      currentProjectTag: _linkedContextTitle,
      anchorKey: _projectBtnKey,
    );
    if (res != null && mounted) {
      setState(() => _linkedContextTitle = res.projectTag);
      _persistNow();
    }
  }

  Future<void> _showMoreMenu(ReflectionEntry existing) async {
    HapticFeedback.lightImpact();
    final l10n = AppLocalizations.of(context);
    final action = await showAnchoredSettingsMenu<String>(
      context: context,
      anchorKey: _moreBtnKey,
      title: l10n.reflectionEntryOptionsTitle,
      options: [
        AnchoredMenuOption(
          value: 'share',
          title: l10n.reflectionEntryShare,
          subtitle: l10n.reflectionShareSubtitle,
          icon: Icons.ios_share_rounded,
          color: const Color(0xFF5856D6),
        ),
        if (existing.editHistory.isNotEmpty)
          AnchoredMenuOption(
            value: 'history',
            title: l10n.reflectionEditHistoryTitle,
            subtitle: l10n.reflectionEditorHistorySubtitle,
            icon: Icons.history_rounded,
            color: const Color(0xFF007AFF),
          ),
        AnchoredMenuOption(
          value: 'delete',
          title: l10n.reflectionEditorDeleteTitle,
          subtitle: l10n.reflectionEditorDeleteSubtitle,
          icon: Icons.delete_outline_rounded,
          isDestructive: true,
        ),
      ],
    );
    if (action == null || !mounted) return;
    if (action == 'share') {
      await _persistNow();
      if (mounted) {
        await ShareReflectionSheet.show(context, _savedEntry ?? existing);
      }
    } else if (action == 'history') {
      ReflectionDialogs.showEditHistory(context, existing);
    } else if (action == 'delete') {
      await _deleteAndExit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final colorScheme = theme.colorScheme;
    final bgColor = theme.scaffoldBackgroundColor;
    final existing = _savedEntry ?? widget.entry;

    final activities = ref.watch(activitiesProvider).valueOrNull ?? const [];
    final projectNames = activities
        .map((a) => a.projectName?.trim() ?? '')
        .where((p) => p.isNotEmpty)
        .toSet()
        .toList()
      ..sort();

    final currentPhase = ref.watch(dayStateProvider).currentPrayerPhase;
    final phaseVisual = prayerPhaseVisual(currentPhase);
    final primaryMoodOpt =
        _selectedMoods.isNotEmpty ? AppMoods.find(_selectedMoods.first) : null;
    final ambientColor = primaryMoodOpt?.color ?? phaseVisual.color;

    final contextLabel = existing != null
        ? [
            if (existing.prayerPhaseName != null)
              l10n.reflectionEditorPrayerPrefix(existing.prayerPhaseName!),
            DateFormat('EEE d MMM · h:mm a', localeCode)
                .format(existing.createdAt),
          ].join(' · ')
        : [
            localizedPrayerName(l10n, currentPhase),
            DateFormat('EEE d MMM', localeCode).format(DateTime.now()),
          ].join(' · ');

    final showStarterPrompts = existing == null &&
        _titleController.text.trim().isEmpty &&
        _bodyController.text.trim().isEmpty;

    final starterPrompts = [
      l10n.reflectionStarterPrompt1,
      l10n.reflectionStarterPrompt2,
      l10n.reflectionStarterPrompt3,
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        await _saveAndExit();
      },
      child: Directionality(
        textDirection: Directionality.of(context),
        child: Scaffold(
          backgroundColor: bgColor,
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
            titleSpacing: 0,
            leading: Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                tooltip: l10n.reflectionEditorBackTooltip,
                onPressed: _saveAndExit,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 6),
                child: Tooltip(
                  message: _isPinned
                      ? l10n.reflectionEntryUnpin
                      : l10n.reflectionEditorPinTooltip,
                  child: Material(
                    color: _isPinned
                        ? colorScheme.primary.withValues(alpha: 0.14)
                        : colorScheme.onSurface
                            .withValues(alpha: isDark ? 0.08 : 0.05),
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _isPinned = !_isPinned);
                        _persistNow();
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8.5),
                        child: Icon(
                          _isPinned
                              ? Icons.push_pin_rounded
                              : Icons.push_pin_outlined,
                          size: 18,
                          color: _isPinned
                              ? colorScheme.primary
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (existing != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 6),
                  child: KeyedSubtree(
                    key: _moreBtnKey,
                    child: Material(
                      color: colorScheme.onSurface
                          .withValues(alpha: isDark ? 0.08 : 0.05),
                      borderRadius: BorderRadius.circular(12),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _showMoreMenu(existing),
                        child: Padding(
                          padding: const EdgeInsets.all(8.5),
                          child: Icon(
                            Icons.more_horiz_rounded,
                            size: 18,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 14),
                child: AnimatedContainer(
                  duration: AppDesignTokens.fast,
                  curve: AppDesignTokens.easeOut,
                  decoration: BoxDecoration(
                    color: _hasChanges
                        ? colorScheme.primary
                        : colorScheme.onSurface
                            .withValues(alpha: isDark ? 0.09 : 0.06),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: _isSaving ? null : _saveAndExit,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 7.5,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_isSaving)
                              SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    _hasChanges
                                        ? Colors.white
                                        : colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              )
                            else
                              Icon(
                                Icons.check_rounded,
                                size: 16,
                                color: _hasChanges
                                    ? Colors.white
                                    : colorScheme.onSurfaceVariant,
                              ),
                            const SizedBox(width: 4),
                            Text(
                              l10n.actionDone,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: _hasChanges
                                    ? Colors.white
                                    : colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: AnimatedContainer(
            duration: AppDesignTokens.normal,
            curve: AppDesignTokens.easeOut,
            decoration: BoxDecoration(
              color: bgColor,
              gradient: RadialGradient(
                center: const Alignment(0.75, -0.92),
                radius: 1.05,
                colors: [
                  ambientColor.withValues(alpha: isDark ? 0.11 : 0.055),
                  bgColor.withValues(alpha: 0.0),
                ],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: ambientColor.withValues(
                                  alpha: isDark ? 0.18 : 0.10,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    primaryMoodOpt?.icon ?? phaseVisual.icon,
                                    size: 14,
                                    color: ambientColor,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    contextLabel,
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: ambientColor,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _titleController,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 22,
                              letterSpacing: -0.2,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.reflectionEditorTitleHint,
                              hintStyle:
                                  theme.textTheme.headlineSmall?.copyWith(
                                fontSize: 22,
                                color: colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.36),
                                fontWeight: FontWeight.w600,
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              fillColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              contentPadding: EdgeInsets.zero,
                            ),
                            textInputAction: TextInputAction.next,
                            maxLines: 2,
                          ),
                          if (_selectedMoods.isNotEmpty ||
                              _linkedContextTitle != null) ...[
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                if (_linkedContextTitle != null)
                                  () {
                                    final ctxTitle = _linkedContextTitle!;
                                    IconData badgeIcon =
                                        ctxTitle.startsWith('تركيز:')
                                            ? Icons.timer_outlined
                                            : Icons.folder_outlined;
                                    Color badgeColor = colorScheme.secondary;
                                    if (ctxTitle.startsWith('مشروع: ')) {
                                      final pName =
                                          ctxTitle.substring('مشروع: '.length);
                                      final info =
                                          ProjectGroupsService.getProjectInfo(
                                              pName);
                                      if (info?.iconName != null) {
                                        badgeIcon = AppIcons.getIconData(
                                            info!.iconName);
                                      }
                                      if (info?.colorHex != null) {
                                        badgeColor = AppIcons.parseColor(
                                                info!.colorHex) ??
                                            colorScheme.secondary;
                                      }
                                    }
                                    return ReflectionEditorBadge(
                                      icon: badgeIcon,
                                      label: ctxTitle,
                                      color: badgeColor,
                                      onRemove: () {
                                        setState(
                                            () => _linkedContextTitle = null);
                                        _persistNow();
                                      },
                                    );
                                  }(),
                                for (final mood in _selectedMoods)
                                  MoodDisplayChip(
                                    mood: mood,
                                    dense: true,
                                    onRemove: () {
                                      HapticFeedback.selectionClick();
                                      setState(
                                          () => _selectedMoods.remove(mood));
                                      _persistNow();
                                    },
                                  ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 14),
                          Divider(
                            height: 0.6,
                            thickness: 0.6,
                            color: colorScheme.onSurface
                                .withValues(alpha: isDark ? 0.09 : 0.07),
                          ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: _bodyController,
                            focusNode: _bodyFocusNode,
                            autofocus: existing == null,
                            maxLines: null,
                            minLines: 4,
                            keyboardType: TextInputType.multiline,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              height: 1.78,
                              fontSize: 16.5,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.reflectionEditorBodyHint,
                              hintStyle: theme.textTheme.bodyLarge?.copyWith(
                                fontSize: 16.5,
                                color: colorScheme.onSurfaceVariant
                                    .withValues(alpha: 0.38),
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              fillColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                          AnimatedSize(
                            duration: AppDesignTokens.normal,
                            curve: AppDesignTokens.easeOut,
                            child: AnimatedOpacity(
                              opacity: showStarterPrompts ? 1.0 : 0.0,
                              duration: AppDesignTokens.fast,
                              child: showStarterPrompts
                                  ? Padding(
                                      padding: const EdgeInsets.only(top: 12),
                                      child: Wrap(
                                        spacing: 8,
                                        runSpacing: 8,
                                        children: [
                                          for (final prompt in starterPrompts)
                                            Material(
                                              color: ambientColor.withValues(
                                                alpha: isDark ? 0.14 : 0.07,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              clipBehavior: Clip.antiAlias,
                                              child: InkWell(
                                                onTap: () =>
                                                    _applyStarterPrompt(prompt),
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 12,
                                                    vertical: 8,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                    border: Border.all(
                                                      color: ambientColor
                                                          .withValues(
                                                        alpha: 0.18,
                                                      ),
                                                      width: AppDesignTokens
                                                          .hairline,
                                                    ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .auto_awesome_rounded,
                                                        size: 13.5,
                                                        color: ambientColor,
                                                      ),
                                                      const SizedBox(width: 6),
                                                      Flexible(
                                                        child: Text(
                                                          prompt,
                                                          style: TextStyle(
                                                            fontSize: 12.5,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            color: theme
                                                                .colorScheme
                                                                .onSurface
                                                                .withValues(
                                                              alpha: 0.78,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ReflectionBottomComposeBar(
                    moodBtnKey: _moodBtnKey,
                    projectBtnKey: _projectBtnKey,
                    moodCount: _selectedMoods.length,
                    moodColor: primaryMoodOpt?.color,
                    hasProject: _linkedContextTitle != null,
                    showProjectAction: projectNames.isNotEmpty,
                    hasChanges: _hasChanges,
                    isSaving: _isSaving,
                    wordCount: _wordCount,
                    onPickMoods: _openMoodPicker,
                    onPickProject: () => _openProjectPicker(projectNames),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
