import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/core/ui/responsive_layout.dart';
import 'package:al_ribat/core/widgets/arabic_time_picker.dart';
import 'package:al_ribat/core/widgets/icon_color_picker.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/reflections/presentation/widgets/apple_morph_route.dart';
import 'package:al_ribat/features/activities/presentation/widgets/templates_sheet.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'add_activity/add_activity_common_widgets.dart';
import 'add_activity/measurable_goal_editor.dart';
import 'add_activity/project_link_editor.dart';

class AddActivitySheet extends ConsumerStatefulWidget {
  const AddActivitySheet({
    super.key,
    required this.onSave,
    this.initialActivity,
    this.initialPhase,
    this.isIndependentInitial = false,
    this.initialProject,
    this.initialGroup,
  });

  final Future<bool> Function(ActivityItem activity) onSave;
  final ActivityItem? initialActivity;
  final PrayerPhase? initialPhase;
  final bool isIndependentInitial;
  final String? initialProject;
  final String? initialGroup;

  /// Opens [AddActivitySheet] with an Apple spatial morph from [sourceContext].
  static Future<ActivityItem?> open(
    BuildContext context, {
    required Future<bool> Function(ActivityItem activity) onSave,
    ActivityItem? initialActivity,
    PrayerPhase? initialPhase,
    bool isIndependentInitial = false,
    String? initialProject,
    String? initialGroup,
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 18,
  }) {
    final sourceRect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push<ActivityItem>(
      AppleMorphRoute<ActivityItem>(
        sourceRect: sourceRect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => AddActivitySheet(
          onSave: onSave,
          initialActivity: initialActivity,
          initialPhase: initialPhase,
          isIndependentInitial: isIndependentInitial,
          initialProject: initialProject,
          initialGroup: initialGroup,
        ),
      ),
    );
  }

  @override
  ConsumerState<AddActivitySheet> createState() => _AddActivitySheetState();
}

class _AddActivitySheetState extends ConsumerState<AddActivitySheet> {
  static const _activityIcons = [
    'task_alt',
    'menu_book',
    'wb_sunny',
    'nights_stay',
    'bedtime',
    'star',
    'fitness_center',
    'directions_walk',
    'water_drop',
    'translate',
    'family_restroom',
    'group',
  ];

  static const _activityColors = [
    '#1F6F4A',
    '#007AFF',
    '#FF9500',
    '#F43F5E',
    '#7C3AED',
    '#00897B',
    '#34C759',
    '#5C6BC0',
    '#E65100',
    '#607D8B',
  ];

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _projectController;
  late final TextEditingController _groupController;
  late final TextEditingController _targetGoalController;
  late final TextEditingController _goalUnitController;

  late bool _isMeasurable;
  late ActivityRepetition _repetition;
  final Set<int> _repeatDays = {};
  late ActivityType _type;
  PrayerPhase? _linkedPrayer;
  late bool _notificationsEnabled;
  late TimeOfDay _reminderTime;
  String? _selectedIcon;
  String? _selectedColor;
  bool _saving = false;
  bool _showProjectFields = false;
  bool _showAppearanceFields = false;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialActivity;
    _titleController = TextEditingController(text: initial?.title ?? '')
      ..addListener(() => setState(() {}));
    _descriptionController =
        TextEditingController(text: initial?.description ?? '');
    _projectController = TextEditingController(
        text: initial?.projectName ?? widget.initialProject ?? '');
    _groupController = TextEditingController(
        text: initial?.groupName ?? widget.initialGroup ?? '');

    _isMeasurable = initial?.isMeasurable ?? false;
    final initialGoal = initial?.targetGoal;
    _targetGoalController = TextEditingController(
      text: initialGoal == null
          ? ''
          : (initialGoal == initialGoal.roundToDouble()
              ? initialGoal.toInt().toString()
              : initialGoal.toString()),
    );
    _goalUnitController = TextEditingController(text: initial?.goalUnit ?? '');

    _repetition = initial?.repetition ??
        (widget.initialProject != null
            ? ActivityRepetition.open
            : ActivityRepetition.daily);
    _repeatDays.addAll(initial?.repeatDays ?? []);

    if (widget.isIndependentInitial) {
      _type = ActivityType.independent;
      _linkedPrayer = null;
    } else if (widget.initialPhase != null) {
      _type = ActivityType.afterPrayer;
      _linkedPrayer = widget.initialPhase;
    } else {
      _type = initial?.type ?? ActivityType.afterPrayer;
      _linkedPrayer = initial?.linkedPrayer ?? PrayerPhase.fajr;
    }

    _notificationsEnabled = initial?.notificationsEnabled ?? false;
    _reminderTime = initial != null &&
            initial.reminderHour != null &&
            initial.reminderMinute != null
        ? TimeOfDay(
            hour: initial.reminderHour!,
            minute: initial.reminderMinute!,
          )
        : TimeOfDay.now();

    _selectedIcon = initial?.iconName;
    _selectedColor = initial?.colorHex;
    _showProjectFields = _projectController.text.isNotEmpty;
    _showAppearanceFields = _selectedIcon != null || _selectedColor != null;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _projectController.dispose();
    _groupController.dispose();
    _targetGoalController.dispose();
    _goalUnitController.dispose();
    super.dispose();
  }

  void _applyTemplate(ActivityTemplate t) {
    setState(() {
      _titleController.text = t.title;
      _descriptionController.text = t.description ?? '';
      _type = t.type;
      _linkedPrayer = t.linkedPrayer ?? _linkedPrayer;
      _selectedIcon = t.iconName;
      _selectedColor = t.colorHex;
      _repetition = t.repetition;
      _repeatDays
        ..clear()
        ..addAll(t.repeatDays);
      _isMeasurable = t.isMeasurable;
      if (t.isMeasurable) {
        final tg = t.targetGoal;
        _targetGoalController.text = tg == null
            ? ''
            : (tg == tg.roundToDouble()
                ? tg.toInt().toString()
                : tg.toString());
        _goalUnitController.text = t.goalUnit ?? '';
      } else {
        _targetGoalController.clear();
        _goalUnitController.clear();
      }
    });
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    if (title.isEmpty || _saving) return;

    setState(() => _saving = true);
    try {
      final selectedDate = ref.read(selectedDateProvider);
      final selectedDateStr = DateFormat('yyyy-MM-dd').format(selectedDate);
      final onceTargetDate = _repetition == ActivityRepetition.once
          ? (widget.initialActivity?.targetDate ?? selectedDateStr)
          : null;
      final createdAt = widget.initialActivity?.createdAt ??
          DateTime(
            selectedDate.year,
            selectedDate.month,
            selectedDate.day,
            12,
          );

      final act = ActivityItem(
        id: widget.initialActivity?.id ??
            DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        repetition: _repetition,
        targetDate: onceTargetDate,
        endDate: widget.initialActivity?.endDate,
        repeatDays: switch (_repetition) {
          ActivityRepetition.weekly => () {
              final valid = _repeatDays.where((d) => d >= 1 && d <= 7).toList();
              return valid.isNotEmpty ? valid : [selectedDate.weekday];
            }(),
          ActivityRepetition.monthly => () {
              final valid =
                  _repeatDays.where((d) => d >= 1 && d <= 31).toList();
              return valid.isNotEmpty ? valid : [selectedDate.day];
            }(),
          _ => const [],
        },
        type: _type,
        linkedPrayer: _type != ActivityType.independent ? _linkedPrayer : null,
        notificationsEnabled: _notificationsEnabled,
        reminderHour: _notificationsEnabled ? _reminderTime.hour : null,
        reminderMinute: _notificationsEnabled ? _reminderTime.minute : null,
        createdAt: createdAt,
        history: widget.initialActivity?.history ?? const [],
        historyDates: widget.initialActivity?.historyDates ?? const {},
        skippedDates: widget.initialActivity?.skippedDates ?? const {},
        orderIndex: widget.initialActivity?.orderIndex ?? 0,
        iconName: _selectedIcon,
        colorHex: _selectedColor,
        projectName: _projectController.text.trim().isEmpty
            ? null
            : _projectController.text.trim(),
        groupName: _groupController.text.trim().isEmpty
            ? null
            : _groupController.text.trim(),
        isMeasurable: _isMeasurable,
        targetGoal: _isMeasurable
            ? ((double.tryParse(_targetGoalController.text.trim()) ?? 0) > 0
                ? double.tryParse(_targetGoalController.text.trim()) ?? 1.0
                : 1.0)
            : null,
        goalUnit: _isMeasurable ? _goalUnitController.text.trim() : null,
      );

      final ok = await widget.onSave(act);
      if (ok && mounted) Navigator.pop(context, act);
    } catch (e, st) {
      reportError('AddActivitySheet._save', e, st);
      if (mounted) {
        appSnack(context, AppFailure.from(e).userMessage, isError: true);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final localeCode = Localizations.localeOf(context).languageCode;
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);
    final canSave = _titleController.text.trim().isNotEmpty;
    final previewColor =
        AppIcons.parseColor(_selectedColor) ?? colorScheme.primary;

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
            tooltip: l10n.actionCancel,
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            widget.initialActivity == null
                ? l10n.activityNewTitle
                : l10n.activityEdit,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          actions: [
            if (widget.initialActivity == null)
              Builder(
                builder: (btnCtx) => Padding(
                  padding: const EdgeInsetsDirectional.only(end: 4),
                  child: InkWell(
                    onTap: () async {
                      HapticFeedback.lightImpact();
                      final t = await TemplatesSheet.open(
                        context,
                        sourceContext: btnCtx,
                        sourceColor:
                            colorScheme.primary.withValues(alpha: 0.14),
                        sourceRadius: 18,
                      );
                      if (t != null) _applyTemplate(t);
                    },
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary.withValues(alpha: 0.11),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.auto_awesome_rounded,
                            size: 16,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            l10n.activityTemplatesBtn,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 12, start: 4),
              child: FilledButton(
                onPressed: canSave && !_saving ? _save : null,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  minimumSize: const Size(0, 34),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: _saving
                    ? const SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        l10n.brainDumpBtnSave,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.6),
            child: Container(height: 0.6, color: dividerColor),
          ),
        ),
        body: ResponsiveCenterFrame(
          maxWidth: 640,
          child: ListView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              16,
              14,
              16,
              MediaQuery.of(context).viewInsets.bottom + 36,
            ),
            children: [
              if (widget.initialActivity == null)
                Builder(
                  builder: (context) {
                    final sel = ref.watch(selectedDateProvider);
                    final now = DateTime.now();
                    final selDay = DateTime(sel.year, sel.month, sel.day);
                    final today = DateTime(now.year, now.month, now.day);
                    if (selDay == today) return const SizedBox.shrink();
                    final isPast = selDay.isBefore(today);
                    final noticeColor = isPast
                        ? const Color(0xFFD97706)
                        : const Color(0xFF007AFF);
                    final noticeIcon =
                        isPast ? Icons.history_rounded : Icons.upcoming_rounded;
                    final dateLabel =
                        DateFormat('EEEE d MMMM', localeCode).format(selDay);
                    final noticeText = isPast
                        ? l10n.activityAddPastNotice(dateLabel)
                        : l10n.activityAddFutureNotice(dateLabel);
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: noticeColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: noticeColor.withValues(alpha: 0.28),
                            width: 0.8,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(noticeIcon, size: 17, color: noticeColor),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                noticeText,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: noticeColor,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              // 1. Basic Info Card
              GroupedCard(
                cardColor: cardColor,
                dividerColor: dividerColor,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: previewColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            AppIcons.getIconData(_selectedIcon),
                            color: previewColor,
                            size: 21,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _titleController,
                            autofocus: widget.initialActivity == null,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            decoration: InputDecoration(
                              hintText: l10n.activityTitleHint,
                              hintStyle: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.36),
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 0.6, thickness: 0.6, color: dividerColor),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
                    child: TextField(
                      controller: _descriptionController,
                      maxLines: 2,
                      minLines: 1,
                      decoration: InputDecoration(
                        hintText: l10n.activityNotesHint,
                        hintStyle: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.45),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),

              SectionLabel(l10n.activitySectionPrayerTime),
              GroupedCard(
                cardColor: cardColor,
                dividerColor: dividerColor,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            for (final phase in PrayerPhase.values)
                              Expanded(
                                child: PrayerOptionChip(
                                  phase: phase,
                                  isSelected:
                                      _type != ActivityType.independent &&
                                          _linkedPrayer == phase,
                                  onTap: () {
                                    HapticFeedback.selectionClick();
                                    setState(() {
                                      if (_type == ActivityType.independent) {
                                        _type = ActivityType.afterPrayer;
                                      }
                                      _linkedPrayer = phase;
                                    });
                                  },
                                ),
                              ),
                            Expanded(
                              child: FreeTaskChip(
                                isSelected: _type == ActivityType.independent,
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  setState(() {
                                    _type = ActivityType.independent;
                                    _linkedPrayer = null;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.topCenter,
                          child: _type != ActivityType.independent
                              ? Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: SlidingTwoOptionBar<ActivityType>(
                                    firstValue: ActivityType.afterPrayer,
                                    firstLabel: l10n.activityAfterPrayer,
                                    secondValue: ActivityType.beforePrayer,
                                    secondLabel: l10n.activityBeforePrayer,
                                    selected: _type,
                                    onChanged: (v) => setState(() => _type = v),
                                  ),
                                )
                              : Padding(
                                  padding: const EdgeInsets.only(top: 10),
                                  child: IndependentTimeRow(
                                    enabled: _notificationsEnabled,
                                    time: _reminderTime,
                                    onToggle: (v) async {
                                      HapticFeedback.selectionClick();
                                      setState(() => _notificationsEnabled = v);
                                      if (v && context.mounted) {
                                        final picked =
                                            await showArabicTimePicker(
                                          context,
                                          initialTime: _reminderTime,
                                          title: l10n.activityFreeTimeTitle,
                                        );
                                        if (picked != null) {
                                          setState(
                                              () => _reminderTime = picked);
                                        }
                                      }
                                    },
                                    onPickTime: () async {
                                      final picked = await showArabicTimePicker(
                                        context,
                                        initialTime: _reminderTime,
                                        title: l10n.activityFreeTimeTitle,
                                      );
                                      if (picked != null) {
                                        setState(() {
                                          _notificationsEnabled = true;
                                          _reminderTime = picked;
                                        });
                                      }
                                    },
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SectionLabel(l10n.activitySectionRepeat),
              GroupedCard(
                cardColor: cardColor,
                dividerColor: dividerColor,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        RepetitionSegmentedBar(
                          selected: _repetition,
                          onChanged: (rep) {
                            HapticFeedback.selectionClick();
                            setState(() {
                              if (_repetition != rep) {
                                _repetition = rep;
                                _repeatDays.clear();
                              }
                            });
                          },
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutCubic,
                          alignment: Alignment.topCenter,
                          child: _buildRepetitionDetails(theme),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SectionLabel(l10n.activitySectionExtra),
              GroupedCard(
                cardColor: cardColor,
                dividerColor: dividerColor,
                children: [
                  // Measurable goal
                  SwitchListTile.adaptive(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                    secondary: const SquircleIcon(
                      icon: Icons.track_changes_rounded,
                      color: Color(0xFF007AFF),
                    ),
                    title: Text(
                      l10n.activityMeasurableTitle,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14.5),
                    ),
                    subtitle: Text(
                      l10n.activityMeasurableSub,
                      style: const TextStyle(fontSize: 12),
                    ),
                    value: _isMeasurable,
                    onChanged: (v) {
                      HapticFeedback.selectionClick();
                      setState(() => _isMeasurable = v);
                    },
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: _isMeasurable
                        ? MeasurableGoalEditor(
                            targetController: _targetGoalController,
                            unitController: _goalUnitController,
                            onChanged: () => setState(() {}),
                          )
                        : const SizedBox.shrink(),
                  ),
                  Divider(
                    height: 0.6,
                    thickness: 0.6,
                    indent: 56,
                    color: dividerColor,
                  ),

                  // Reminder toggle
                  SwitchListTile.adaptive(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                    secondary: const SquircleIcon(
                      icon: Icons.notifications_active_rounded,
                      color: Color(0xFFFF3B30),
                    ),
                    title: Text(
                      l10n.activityCustomReminderTitle,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14.5),
                    ),
                    subtitle: _notificationsEnabled
                        ? InkWell(
                            onTap: () async {
                              final p = await showArabicTimePicker(
                                context,
                                initialTime: _reminderTime,
                                title: l10n.activityCustomReminderTimeTitle,
                              );
                              if (p != null) setState(() => _reminderTime = p);
                            },
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 2),
                              child: Text(
                                l10n.activityCustomReminderValue(
                                  formatArabicTime(_reminderTime),
                                ),
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          )
                        : null,
                    value: _notificationsEnabled,
                    onChanged: (v) async {
                      HapticFeedback.selectionClick();
                      setState(() => _notificationsEnabled = v);
                      if (v) {
                        await ref
                            .read(notificationServiceProvider)
                            .ensureNotificationPermission();
                        if (context.mounted) {
                          final p = await showArabicTimePicker(
                            context,
                            initialTime: _reminderTime,
                            title: l10n.activityCustomReminderTimeTitle,
                          );
                          if (p != null) setState(() => _reminderTime = p);
                        }
                      }
                    },
                  ),
                  Divider(
                    height: 0.6,
                    thickness: 0.6,
                    indent: 56,
                    color: dividerColor,
                  ),

                  // Project & Group
                  ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                    leading: const SquircleIcon(
                      icon: Icons.folder_rounded,
                      color: Color(0xFFFF9500),
                    ),
                    title: Text(
                      l10n.activityLinkProjectTitle,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14.5),
                    ),
                    subtitle: _projectController.text.isNotEmpty
                        ? Text(
                            _groupController.text.isNotEmpty
                                ? '${_projectController.text} • ${_groupController.text}'
                                : _projectController.text,
                            style: TextStyle(
                              fontSize: 12,
                              color: colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        : null,
                    trailing: Icon(
                      _showProjectFields
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                    ),
                    onTap: () => setState(
                        () => _showProjectFields = !_showProjectFields),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: _showProjectFields
                        ? ProjectLinkEditor(
                            projectController: _projectController,
                            groupController: _groupController,
                            onChanged: () => setState(() {}),
                          )
                        : const SizedBox.shrink(),
                  ),
                  Divider(
                    height: 0.6,
                    thickness: 0.6,
                    indent: 56,
                    color: dividerColor,
                  ),

                  // Appearance
                  ListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                    leading: SquircleIcon(
                      icon: Icons.palette_rounded,
                      color: previewColor,
                    ),
                    title: Text(
                      l10n.activityAppearanceTitle,
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 14.5),
                    ),
                    trailing: Icon(
                      _showAppearanceFields
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                    ),
                    onTap: () => setState(
                        () => _showAppearanceFields = !_showAppearanceFields),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: _showAppearanceFields
                        ? Padding(
                            padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
                            child: IconColorPickerWidget(
                              selectedIcon: _selectedIcon,
                              selectedColor: _selectedColor,
                              colors: _activityColors,
                              quickIcons: _activityIcons,
                              fallbackColor: previewColor,
                              onIconSelected: (icon) =>
                                  setState(() => _selectedIcon = icon),
                              onColorSelected: (hex) =>
                                  setState(() => _selectedColor = hex),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRepetitionDetails(ThemeData theme) {
    final l10n = AppLocalizations.of(context);
    if (_repetition == ActivityRepetition.open) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Text(
          l10n.activityOpenRepeatDesc,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.primary.withValues(alpha: 0.85),
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }
    if (_repetition == ActivityRepetition.once) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Text(
          l10n.activityOnceRepeatDate(
            DateFormat('yyyy/MM/dd').format(ref.watch(selectedDateProvider)),
          ),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      );
    }
    if (_repetition == ActivityRepetition.weekly) {
      final days = [
        l10n.weekdayMonShort,
        l10n.weekdayTueShort,
        l10n.weekdayWedShort,
        l10n.weekdayThuShort,
        l10n.weekdayFriShort,
        l10n.weekdaySatShort,
        l10n.weekdaySunShort,
      ];
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Row(
          children: [
            for (int i = 1; i <= 7; i++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        if (_repeatDays.contains(i)) {
                          _repeatDays.remove(i);
                        } else {
                          _repeatDays.add(i);
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      decoration: BoxDecoration(
                        color: _repeatDays.contains(i)
                            ? theme.colorScheme.primary
                            : theme.colorScheme.surfaceContainerHighest
                                .withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          days[i - 1],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: _repeatDays.contains(i)
                                ? theme.colorScheme.onPrimary
                                : theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }
    if (_repetition == ActivityRepetition.monthly) {
      return Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Wrap(
          spacing: 5,
          runSpacing: 5,
          children: [
            for (int i = 1; i <= 31; i++)
              GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() {
                    if (_repeatDays.contains(i)) {
                      _repeatDays.remove(i);
                    } else {
                      _repeatDays.add(i);
                    }
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 34,
                  height: 30,
                  decoration: BoxDecoration(
                    color: _repeatDays.contains(i)
                        ? theme.colorScheme.primary
                        : theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      '$i',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: _repeatDays.contains(i)
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
