import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_providers.dart';
import 'package:al_ribat/features/projects/data/project_metadata_service.dart';
import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';
import 'package:al_ribat/features/reflections/presentation/widgets/apple_morph_route.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../application/brain_dump_provider.dart';
import '../data/smart_triage_service.dart';
import '../domain/brain_dump_item.dart';
import 'widgets/brain_dump_triage_card.dart';

/// Full-screen calm Brain Dump & Smart Triage workspace opened with AppleMorphRoute.
class BrainDumpScreen extends ConsumerStatefulWidget {
  const BrainDumpScreen({super.key, this.initialTab = 0});

  final int initialTab;

  static Future<void> open(
    BuildContext context, {
    int initialTab = 0,
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 18,
  }) {
    final rect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push<void>(
      AppleMorphRoute<void>(
        sourceRect: rect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => BrainDumpScreen(initialTab: initialTab),
      ),
    );
  }

  @override
  ConsumerState<BrainDumpScreen> createState() => _BrainDumpScreenState();
}

class _BrainDumpScreenState extends ConsumerState<BrainDumpScreen> {
  final _ctrl = TextEditingController();
  late int _tabIndex;
  List<TriageSuggestion>? _suggestions;
  String? _activeDumpId;
  bool _bulkInboxMode = false;
  bool _analyzing = false;
  bool _applying = false;
  bool _usedAi = false;
  bool _fellBackToOffline = false;

  List<(IconData, String, String, Color)> _quickPrompts(
          AppLocalizations l10n) =>
      [
        (
          Icons.phone_in_talk_rounded,
          l10n.brainDumpPromptContact,
          l10n.brainDumpPromptContactPrefix,
          const Color(0xFFFF9500),
        ),
        (
          Icons.shopping_bag_outlined,
          l10n.brainDumpPromptErrand,
          l10n.brainDumpPromptErrandPrefix,
          const Color(0xFF007AFF),
        ),
        (
          Icons.lightbulb_outline_rounded,
          l10n.brainDumpPromptIdea,
          l10n.brainDumpPromptIdeaPrefix,
          const Color(0xFF5856D6),
        ),
        (
          Icons.menu_book_rounded,
          l10n.brainDumpPromptResearch,
          l10n.brainDumpPromptResearchPrefix,
          const Color(0xFF0D9488),
        ),
      ];

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab.clamp(0, 1);
    _ctrl.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  List<String> _knownProjectNames() {
    final acts =
        ref.read(activitiesProvider).valueOrNull ?? const <ActivityItem>[];
    return <String>{
      ...ProjectGroupsService.getAllProjectNames(),
      for (final a in acts)
        if ((a.projectName ?? '').trim().isNotEmpty) a.projectName!.trim(),
    }.toList()
      ..sort();
  }

  void _insertPrefix(String prefix) {
    final cur = _ctrl.text;
    final needsNewline = cur.isNotEmpty && !cur.endsWith('\n');
    final next = '$cur${needsNewline ? '\n' : ''}$prefix';
    _ctrl.text = next;
    _ctrl.selection = TextSelection.collapsed(offset: next.length);
    HapticFeedback.selectionClick();
  }

  Future<void> _saveForLater() async {
    final l10n = AppLocalizations.of(context);
    final clean = _ctrl.text.trim();
    if (clean.isEmpty) {
      appSnack(context, l10n.brainDumpEmptyWarning);
      return;
    }
    await ref.read(brainDumpProvider.notifier).addDump(clean);
    _ctrl.clear();
    HapticFeedback.lightImpact();
    if (mounted) {
      appSnack(context, l10n.brainDumpSavedInbox);
    }
  }

  Future<void> _runSmartTriage(
    String raw, {
    String? dumpId,
    bool bulkInbox = false,
    bool forceOffline = false,
  }) async {
    final l10n = AppLocalizations.of(context);
    final clean = raw.trim();
    if (clean.isEmpty) {
      appSnack(context, l10n.brainDumpTriageEmptyWarning);
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() {
      _analyzing = true;
      _tabIndex = 0;
    });
    try {
      final result = await SmartTriageService.analyzeSmart(
        rawText: clean,
        config: ref.read(aiConfigProvider),
        groqClient: ref.read(groqClientProvider),
        localClient: ref.read(localLlmClientProvider),
        knownProjects: _knownProjectNames(),
        forceOffline: forceOffline,
      );
      if (!mounted) return;
      if (result.suggestions.isEmpty) {
        appSnack(context, l10n.brainDumpTriageUnclearWarning);
        return;
      }
      HapticFeedback.selectionClick();
      setState(() {
        _suggestions = result.suggestions;
        _activeDumpId = dumpId;
        _bulkInboxMode = bulkInbox;
        _usedAi = result.usedAi;
        _fellBackToOffline = result.fellBackToOffline;
      });
    } finally {
      if (mounted) setState(() => _analyzing = false);
    }
  }

  Future<void> _applyAll() async {
    final list = _suggestions;
    if (list == null || list.isEmpty || _applying) return;
    setState(() => _applying = true);
    try {
      await ref.read(brainDumpProvider.notifier).applySuggestions(
            list,
            removeDumpId: _activeDumpId,
          );
      if (_bulkInboxMode) {
        await ref.read(brainDumpProvider.notifier).clearAllDumps();
      }
      // Preserve unsaved _ctrl draft when triaging an existing inbox item.
      if (_activeDumpId == null && !_bulkInboxMode) {
        _ctrl.clear();
      }
      HapticFeedback.mediumImpact();
      if (!mounted) return;
      final count = list.length;
      setState(() {
        _suggestions = null;
        _activeDumpId = null;
        _bulkInboxMode = false;
      });
      final l10n = AppLocalizations.of(context);
      appSnack(context, l10n.brainDumpAppliedAll(count));
    } finally {
      if (mounted) setState(() => _applying = false);
    }
  }

  Future<void> _approveSingle(int index) async {
    final list = _suggestions;
    if (list == null || index < 0 || index >= list.length) return;
    final item = list[index];
    final isLast = list.length == 1;
    await ref.read(brainDumpProvider.notifier).applySuggestions(
      [item],
      removeDumpId: isLast ? _activeDumpId : null,
    );
    if (isLast && _bulkInboxMode) {
      await ref.read(brainDumpProvider.notifier).clearAllDumps();
    }
    if (isLast && _activeDumpId == null && !_bulkInboxMode) {
      _ctrl.clear();
    }
    if (!mounted) return;
    setState(() {
      _suggestions!.removeAt(index);
      if (_suggestions!.isEmpty) {
        _suggestions = null;
        _activeDumpId = null;
        _bulkInboxMode = false;
      }
    });
    appSnack(
      context,
      AppLocalizations.of(context).brainDumpApprovedSingle(item.title),
    );
  }

  Future<void> _createProject(String name) async {
    final clean = name.trim();
    if (clean.isEmpty) return;
    await ProjectGroupsService.saveProjectInfo(clean);
    ref.read(projectsMetadataRevisionProvider.notifier).state++;
    if (mounted) setState(() {});
  }

  String _relativeTime(BuildContext context, DateTime dt) {
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final diff = DateTime.now().difference(dt);
    if (diff.inMinutes < 1) return l10n.brainDumpTimeNow;
    if (diff.inMinutes < 60) return l10n.brainDumpTimeMinsAgo(diff.inMinutes);
    if (diff.inHours < 24) return l10n.brainDumpTimeHoursAgo(diff.inHours);
    return DateFormat('d MMM', localeCode).format(dt);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final inbox = ref.watch(brainDumpProvider);
    final aiConfigured = ref.watch(aiConfigProvider).isConfigured;
    final knownProjects = _knownProjectNames();
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close_rounded),
            tooltip: l10n.brainDumpCloseTooltip,
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            l10n.brainDumpTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(52),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                  child: SizedBox(
                    width: double.infinity,
                    child: CupertinoSlidingSegmentedControl<int>(
                      groupValue: _tabIndex,
                      backgroundColor: colorScheme.surfaceContainerHighest
                          .withValues(alpha: isDark ? 0.55 : 0.7),
                      thumbColor:
                          isDark ? const Color(0xFF1D2D48) : Colors.white,
                      children: {
                        0: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          child: Text(
                            l10n.brainDumpTabCapture,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: _tabIndex == 0
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                        1: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 7),
                          child: Text(
                            inbox.isEmpty
                                ? l10n.brainDumpTabInbox
                                : l10n.brainDumpTabInboxCount(inbox.length),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: _tabIndex == 1
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ),
                      },
                      onValueChanged: (v) {
                        if (v == null) return;
                        HapticFeedback.selectionClick();
                        setState(() => _tabIndex = v);
                      },
                    ),
                  ),
                ),
                Container(height: 0.6, color: dividerColor),
              ],
            ),
          ),
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          child: _tabIndex == 0
              ? _buildCaptureTab(
                  context,
                  theme,
                  colorScheme,
                  cardBg,
                  dividerColor,
                  aiConfigured,
                  knownProjects,
                )
              : _buildInboxTab(
                  context,
                  theme,
                  colorScheme,
                  cardBg,
                  dividerColor,
                  inbox,
                ),
        ),
      ),
    );
  }

  Widget _buildCaptureTab(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    Color cardBg,
    Color dividerColor,
    bool aiConfigured,
    List<String> knownProjects,
  ) {
    final l10n = AppLocalizations.of(context);
    final hasText = _ctrl.text.trim().isNotEmpty;
    return ListView(
      key: const ValueKey('capture_tab'),
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: EdgeInsets.fromLTRB(
        16,
        14,
        16,
        MediaQuery.viewInsetsOf(context).bottom + 28,
      ),
      children: [
        // Calm writing surface
        Container(
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: dividerColor, width: 0.7),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                child: Row(
                  children: [
                    for (final (icon, label, prefix, color)
                        in _quickPrompts(l10n)) ...[
                      Material(
                        color: color.withValues(alpha: 0.11),
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => _insertPrefix(prefix),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 5,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(icon, size: 14, color: color),
                                const SizedBox(width: 4),
                                Text(
                                  label,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: color,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
              ),
              Divider(height: 0.6, thickness: 0.6, color: dividerColor),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 6, 14, 12),
                child: TextField(
                  controller: _ctrl,
                  minLines: 4,
                  maxLines: 8,
                  autofocus: true,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                  decoration: InputDecoration(
                    hintText: l10n.brainDumpHint,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.38),
                      height: 1.5,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
              Divider(height: 0.6, thickness: 0.6, color: dividerColor),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Row(
                  children: [
                    Material(
                      color: hasText
                          ? colorScheme.primary.withValues(alpha: 0.11)
                          : colorScheme.onSurface.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(13),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(13),
                        onTap: hasText && !_analyzing ? _saveForLater : null,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 11.5,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.inbox_rounded,
                                size: 17,
                                color: hasText
                                    ? colorScheme.primary
                                    : colorScheme.onSurface
                                        .withValues(alpha: 0.35),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.brainDumpBtnSave,
                                maxLines: 1,
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                  color: hasText
                                      ? colorScheme.primary
                                      : colorScheme.onSurface
                                          .withValues(alpha: 0.35),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: hasText && !_analyzing
                            ? () => _runSmartTriage(_ctrl.text)
                            : null,
                        icon: _analyzing
                            ? SizedBox(
                                width: 15,
                                height: 15,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: colorScheme.onPrimary,
                                ),
                              )
                            : Icon(
                                aiConfigured
                                    ? Icons.auto_awesome_rounded
                                    : Icons.bolt_rounded,
                                size: 18,
                              ),
                        label: Text(
                          _analyzing
                              ? l10n.brainDumpBtnAnalyzing
                              : (aiConfigured
                                  ? l10n.brainDumpBtnSmartTriageAi
                                  : l10n.brainDumpBtnSmartTriage),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        style: FilledButton.styleFrom(
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 11.5),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Triage results
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: (_suggestions != null && _suggestions!.isNotEmpty)
              ? Padding(
                  padding: const EdgeInsets.only(top: 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Text(
                            l10n.brainDumpSuggestionsTitle(
                                _suggestions!.length),
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: (_usedAi
                                      ? const Color(0xFF5856D6)
                                      : const Color(0xFF0D9488))
                                  .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              _usedAi
                                  ? l10n.brainDumpSourceAi
                                  : (_fellBackToOffline
                                      ? l10n.brainDumpSourceFallback
                                      : l10n.brainDumpSourceLocal),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: _usedAi
                                    ? const Color(0xFF5856D6)
                                    : const Color(0xFF0D9488),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      for (var i = 0; i < _suggestions!.length; i++)
                        BrainDumpTriageCard(
                          suggestion: _suggestions![i],
                          knownProjects: knownProjects,
                          onChanged: (next) {
                            setState(() => _suggestions![i] = next);
                          },
                          onApprove: () => _approveSingle(i),
                          onRemove: () {
                            setState(() => _suggestions!.removeAt(i));
                          },
                          onCreateProject: _createProject,
                        ),
                      const SizedBox(height: 6),
                      FilledButton.icon(
                        onPressed: _applying ? null : _applyAll,
                        icon: const Icon(Icons.done_all_rounded, size: 19),
                        label: Text(
                          _applying
                              ? l10n.brainDumpBtnApplying
                              : l10n.brainDumpBtnApplyAll(_suggestions!.length),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildInboxTab(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    Color cardBg,
    Color dividerColor,
    List<BrainDumpItem> inbox,
  ) {
    final l10n = AppLocalizations.of(context);
    if (inbox.isEmpty) {
      return Center(
        key: const ValueKey('inbox_empty'),
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.inbox_rounded,
                  size: 30,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.brainDumpInboxEmptyTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.brainDumpInboxEmptySubtitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      key: const ValueKey('inbox_list'),
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
      children: [
        if (inbox.length > 1)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: FilledButton.tonalIcon(
              onPressed: _analyzing
                  ? null
                  : () => _runSmartTriage(
                        inbox.map((e) => e.rawText).join('\n'),
                        bulkInbox: true,
                      ),
              icon: const Icon(Icons.auto_fix_high_rounded, size: 18),
              label: Text(
                l10n.brainDumpInboxTriageAll(inbox.length),
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        for (var i = 0; i < inbox.length; i++)
          _InboxCard(
            key: ValueKey('inbox_${inbox[i].id}'),
            item: inbox[i],
            relativeTime: _relativeTime(context, inbox[i].createdAt),
            onApprove: () async {
              final item = inbox[i];
              final suggestions = SmartTriageService.analyzeOffline(
                item.rawText,
                knownProjects: _knownProjectNames(),
              );
              if (suggestions.isEmpty) return;
              await ref.read(brainDumpProvider.notifier).applySuggestions(
                    suggestions,
                    removeDumpId: item.id,
                  );
              HapticFeedback.mediumImpact();
              if (!context.mounted) return;
              appSnack(
                context,
                suggestions.length == 1
                    ? l10n.brainDumpApprovedSingle(suggestions.first.title)
                    : l10n.brainDumpApprovedCount(suggestions.length),
              );
            },
            onTriage: () => _runSmartTriage(
              inbox[i].rawText,
              dumpId: inbox[i].id,
            ),
            onEdit: (newText) => ref
                .read(brainDumpProvider.notifier)
                .updateDump(inbox[i].id, newText),
            onDelete: () async {
              final removed = inbox[i];
              await ref.read(brainDumpProvider.notifier).removeDump(removed.id);
              if (!context.mounted) return;
              appSnack(
                context,
                l10n.brainDumpInboxDeleted,
                actionLabel: l10n.actionUndo,
                onAction: () =>
                    ref.read(brainDumpProvider.notifier).restoreDump(removed),
              );
            },
          ),
      ],
    );
  }
}

class _InboxCard extends StatelessWidget {
  const _InboxCard({
    super.key,
    required this.item,
    required this.relativeTime,
    required this.onApprove,
    required this.onTriage,
    required this.onEdit,
    required this.onDelete,
  });

  final BrainDumpItem item;
  final String relativeTime;
  final VoidCallback onApprove;
  final VoidCallback onTriage;
  final ValueChanged<String> onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.07);
    const indigo = Color(0xFF5856D6);
    const green = Color(0xFF28A745);
    const red = Color(0xFFFF3B30);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme.onSurface.withValues(alpha: isDark ? 0.09 : 0.07),
          width: 0.7,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Builder(
            builder: (ctx) => InkWell(
              onTap: () => showAnchoredPopover<void>(
                ctx,
                width: 280,
                preferAbove: false,
                builder: (_) => _EditInboxTextPopover(
                  initialText: item.rawText,
                  onSave: onEdit,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: indigo.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: const Icon(
                        Icons.sticky_note_2_outlined,
                        size: 17,
                        color: indigo,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.rawText,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            relativeTime,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontSize: 11,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.48),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Divider(height: 0.6, thickness: 0.6, color: dividerColor),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: _InboxActionPill(
                    icon: Icons.check_rounded,
                    label: l10n.brainDumpInboxApprove,
                    color: green,
                    onTap: onApprove,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: _InboxActionPill(
                    icon: Icons.auto_awesome_rounded,
                    label: l10n.brainDumpInboxTriage,
                    color: indigo,
                    onTap: onTriage,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: _InboxActionPill(
                    icon: Icons.delete_outline_rounded,
                    label: l10n.actionDelete,
                    color: red,
                    onTap: onDelete,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InboxActionPill extends StatelessWidget {
  const _InboxActionPill({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: 0.11),
      borderRadius: BorderRadius.circular(11),
      child: InkWell(
        borderRadius: BorderRadius.circular(11),
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15.5, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EditInboxTextPopover extends StatefulWidget {
  const _EditInboxTextPopover({
    required this.initialText,
    required this.onSave,
  });

  final String initialText;
  final ValueChanged<String> onSave;

  @override
  State<_EditInboxTextPopover> createState() => _EditInboxTextPopoverState();
}

class _EditInboxTextPopoverState extends State<_EditInboxTextPopover> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initialText);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.brainDumpEditSavedTitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _ctrl,
            autofocus: true,
            maxLines: 4,
            minLines: 1,
          ),
          const SizedBox(height: 10),
          FilledButton(
            onPressed: () {
              final clean = _ctrl.text.trim();
              if (clean.isNotEmpty) widget.onSave(clean);
              Navigator.pop(context);
            },
            child: Text(l10n.brainDumpBtnSave),
          ),
        ],
      ),
    );
  }
}
