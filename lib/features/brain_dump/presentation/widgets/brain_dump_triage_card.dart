import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_prayer_hero_card.dart';
import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/brain_dump_item.dart';

/// Clean Apple/Telegram-style triage card with anchored popovers for editing
/// title, kind, linked prayer (before/after), schedule/repetition (with weekday
/// picker for weekly), project (with inline new project creation), and instant
/// single-item approval.
class BrainDumpTriageCard extends StatelessWidget {
  const BrainDumpTriageCard({
    super.key,
    required this.suggestion,
    required this.knownProjects,
    required this.onChanged,
    required this.onApprove,
    required this.onRemove,
    required this.onCreateProject,
  });

  final TriageSuggestion suggestion;
  final List<String> knownProjects;
  final ValueChanged<TriageSuggestion> onChanged;
  final VoidCallback onApprove;
  final VoidCallback onRemove;
  final Future<void> Function(String name) onCreateProject;

  List<(int, String)> _weekDays(AppLocalizations l10n) => [
        (DateTime.saturday, l10n.weekdaySatShort),
        (DateTime.sunday, l10n.weekdaySunShort),
        (DateTime.monday, l10n.weekdayMonShort),
        (DateTime.tuesday, l10n.weekdayTueShort),
        (DateTime.wednesday, l10n.weekdayWedShort),
        (DateTime.thursday, l10n.weekdayThuShort),
        (DateTime.friday, l10n.weekdayFriShort),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    final (kindLabel, accent, kindIcon) = switch (suggestion.kind) {
      BrainDumpKind.task => (
          l10n.triageKindTask,
          const Color(0xFF007AFF),
          Icons.check_circle_outline_rounded,
        ),
      BrainDumpKind.contact => (
          l10n.triageKindContact,
          const Color(0xFFFF9500),
          Icons.phone_in_talk_rounded,
        ),
      BrainDumpKind.thought => (
          l10n.triageKindThought,
          const Color(0xFF5856D6),
          Icons.lightbulb_outline_rounded,
        ),
    };

    final prayerLabel = suggestion.linkedPrayer == null
        ? l10n.triageNoPrayer
        : (suggestion.activityType == ActivityType.beforePrayer
            ? l10n.triageBeforePrayer(
                localizedPrayerName(l10n, suggestion.linkedPrayer!),
              )
            : l10n.triageAfterPrayer(
                localizedPrayerName(l10n, suggestion.linkedPrayer!),
              ));

    final scheduleLabel = switch (suggestion.repetition) {
      ActivityRepetition.daily => l10n.triageScheduleDaily,
      ActivityRepetition.weekly => suggestion.repeatDays.isEmpty
          ? l10n.triageScheduleWeekly
          : l10n.triageScheduleWeeklyCount(suggestion.repeatDays.length),
      ActivityRepetition.monthly => l10n.triageScheduleMonthly,
      ActivityRepetition.open => l10n.triageScheduleOpen,
      ActivityRepetition.once =>
        suggestion.isTomorrow ? l10n.triageScheduleTomorrow : l10n.dayToday,
    };

    final isWeekly = suggestion.kind != BrainDumpKind.thought &&
        suggestion.repetition == ActivityRepetition.weekly;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.onSurface.withValues(alpha: isDark ? 0.09 : 0.07),
          width: 0.7,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 10, 12, 8),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(kindIcon, size: 18, color: accent),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Builder(
                    builder: (titleCtx) => GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _openEditTitlePopover(titleCtx),
                      child: Text(
                        suggestion.title,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Material(
                  color: const Color(0xFF34C759).withValues(alpha: 0.14),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      onApprove();
                    },
                    child: const SizedBox(
                      width: 30,
                      height: 30,
                      child: Icon(
                        Icons.check_rounded,
                        size: 18,
                        color: Color(0xFF28A745),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Material(
                  color: colorScheme.onSurface.withValues(alpha: 0.06),
                  shape: const CircleBorder(),
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onRemove();
                    },
                    child: SizedBox(
                      width: 28,
                      height: 28,
                      child: Icon(
                        Icons.close_rounded,
                        size: 16,
                        color: colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(
            height: 0.6,
            thickness: 0.6,
            color: colorScheme.onSurface.withValues(alpha: 0.07),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children: [
                Builder(
                  builder: (ctx) => _MetaPill(
                    icon: kindIcon,
                    label: kindLabel,
                    color: accent,
                    onTap: () => _openKindPopover(ctx),
                  ),
                ),
                if (suggestion.kind != BrainDumpKind.thought) ...[
                  const SizedBox(width: 6),
                  Builder(
                    builder: (ctx) => _MetaPill(
                      icon: Icons.mosque_outlined,
                      label: prayerLabel,
                      color: suggestion.linkedPrayer != null
                          ? const Color(0xFF0D9488)
                          : colorScheme.onSurface.withValues(alpha: 0.62),
                      onTap: () => _openPrayerPopover(ctx),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Builder(
                    builder: (ctx) => _MetaPill(
                      icon: Icons.schedule_rounded,
                      label: scheduleLabel,
                      color: suggestion.isTomorrow ||
                              suggestion.repetition != ActivityRepetition.once
                          ? const Color(0xFF007AFF)
                          : colorScheme.onSurface.withValues(alpha: 0.62),
                      onTap: () => _openSchedulePopover(ctx),
                    ),
                  ),
                ],
                const SizedBox(width: 6),
                Builder(
                  builder: (ctx) => _MetaPill(
                    icon: Icons.folder_outlined,
                    label: suggestion.projectName ?? l10n.triageProjectLabel,
                    color: suggestion.projectName != null
                        ? const Color(0xFF7C3AED)
                        : colorScheme.onSurface.withValues(alpha: 0.62),
                    onTap: () => _openProjectPopover(ctx),
                  ),
                ),
              ],
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            child: isWeekly
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        for (final (weekday, shortLabel) in _weekDays(l10n))
                          _WeekdayDot(
                            label: shortLabel,
                            selected: suggestion.repeatDays.contains(weekday),
                            onTap: () {
                              HapticFeedback.selectionClick();
                              final next =
                                  List<int>.from(suggestion.repeatDays);
                              if (next.contains(weekday)) {
                                next.remove(weekday);
                              } else {
                                next.add(weekday);
                                next.sort();
                              }
                              onChanged(suggestion.copyWith(repeatDays: next));
                            },
                          ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  void _openEditTitlePopover(BuildContext anchorCtx) {
    HapticFeedback.lightImpact();
    showAnchoredPopover<void>(
      anchorCtx,
      width: 290,
      preferAbove: false,
      anchorRadius: 10,
      builder: (_) => _EditTitlePopoverBody(
        initialText: suggestion.title,
        onSave: (text) => onChanged(suggestion.copyWith(title: text)),
      ),
    );
  }

  void _openKindPopover(BuildContext anchorCtx) {
    final l10n = AppLocalizations.of(anchorCtx);
    HapticFeedback.lightImpact();
    showAnchoredPopover<void>(
      anchorCtx,
      width: 190,
      preferAbove: false,
      anchorRadius: 10,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PopoverActionRow(
            icon: Icons.check_circle_outline_rounded,
            color: const Color(0xFF007AFF),
            label: l10n.triageKindTask,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(suggestion.copyWith(kind: BrainDumpKind.task));
            },
          ),
          PopoverActionRow(
            icon: Icons.phone_in_talk_rounded,
            color: const Color(0xFFFF9500),
            label: l10n.triageKindContact,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(suggestion.copyWith(kind: BrainDumpKind.contact));
            },
          ),
          PopoverActionRow(
            icon: Icons.lightbulb_outline_rounded,
            color: const Color(0xFF5856D6),
            label: l10n.triageKindThoughtFull,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(suggestion.copyWith(kind: BrainDumpKind.thought));
            },
          ),
        ],
      ),
    );
  }

  void _openPrayerPopover(BuildContext anchorCtx) {
    final l10n = AppLocalizations.of(anchorCtx);
    HapticFeedback.lightImpact();
    showAnchoredPopover<void>(
      anchorCtx,
      width: 220,
      preferAbove: false,
      anchorRadius: 10,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PopoverActionRow(
            icon: Icons.clear_rounded,
            color: Colors.grey,
            label: l10n.triageNoPrayerLong,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(
                suggestion.copyWith(
                  clearLinkedPrayer: true,
                  activityType: ActivityType.independent,
                ),
              );
            },
          ),
          for (final p in PrayerPhase.values) ...[
            PopoverActionRow(
              icon: Icons.wb_twilight_rounded,
              color: const Color(0xFF0D9488),
              label: l10n.triageAfterPrayer(localizedPrayerName(l10n, p)),
              onTap: () {
                Navigator.pop(popCtx);
                onChanged(
                  suggestion.copyWith(
                    linkedPrayer: p,
                    activityType: ActivityType.afterPrayer,
                  ),
                );
              },
            ),
            PopoverActionRow(
              icon: Icons.schedule_rounded,
              color: const Color(0xFF3B82F6),
              label: l10n.triageBeforePrayer(localizedPrayerName(l10n, p)),
              onTap: () {
                Navigator.pop(popCtx);
                onChanged(
                  suggestion.copyWith(
                    linkedPrayer: p,
                    activityType: ActivityType.beforePrayer,
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }

  void _openSchedulePopover(BuildContext anchorCtx) {
    final l10n = AppLocalizations.of(anchorCtx);
    HapticFeedback.lightImpact();
    showAnchoredPopover<void>(
      anchorCtx,
      width: 205,
      preferAbove: false,
      anchorRadius: 10,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PopoverActionRow(
            icon: Icons.today_rounded,
            color: const Color(0xFF34C759),
            label: l10n.triageScheduleTodayOnce,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(
                suggestion.copyWith(
                  repetition: ActivityRepetition.once,
                  isTomorrow: false,
                ),
              );
            },
          ),
          PopoverActionRow(
            icon: Icons.event_rounded,
            color: const Color(0xFF007AFF),
            label: l10n.triageScheduleTomorrowOnce,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(
                suggestion.copyWith(
                  repetition: ActivityRepetition.once,
                  isTomorrow: true,
                ),
              );
            },
          ),
          PopoverActionRow(
            icon: Icons.repeat_rounded,
            color: const Color(0xFF0D9488),
            label: l10n.triageScheduleDaily,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(
                suggestion.copyWith(
                  repetition: ActivityRepetition.daily,
                  isTomorrow: false,
                ),
              );
            },
          ),
          PopoverActionRow(
            icon: Icons.date_range_rounded,
            color: const Color(0xFF5856D6),
            label: l10n.triageScheduleWeeklyPick,
            onTap: () {
              Navigator.pop(popCtx);
              final defaults = suggestion.repeatDays.isNotEmpty
                  ? suggestion.repeatDays
                  : [DateTime.now().weekday];
              onChanged(
                suggestion.copyWith(
                  repetition: ActivityRepetition.weekly,
                  repeatDays: defaults,
                  isTomorrow: false,
                ),
              );
            },
          ),
          PopoverActionRow(
            icon: Icons.all_inclusive_rounded,
            color: const Color(0xFFFF9500),
            label: l10n.triageScheduleOpenLong,
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(
                suggestion.copyWith(
                  repetition: ActivityRepetition.open,
                  isTomorrow: false,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _openProjectPopover(BuildContext anchorCtx) {
    HapticFeedback.lightImpact();
    showAnchoredPopover<void>(
      anchorCtx,
      width: 240,
      preferAbove: false,
      anchorRadius: 10,
      builder: (_) => _ProjectPickerPopoverBody(
        knownProjects: knownProjects,
        onSelect: (proj) {
          if (proj == null) {
            onChanged(suggestion.copyWith(clearProjectName: true));
          } else {
            onChanged(suggestion.copyWith(projectName: proj));
          }
        },
        onCreateNew: (name) async {
          await onCreateProject(name);
          onChanged(suggestion.copyWith(projectName: name));
        },
      ),
    );
  }
}

class _WeekdayDot extends StatelessWidget {
  const _WeekdayDot({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    const accent = Color(0xFF5856D6);
    return Material(
      color: selected ? accent : colorScheme.onSurface.withValues(alpha: 0.06),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 34,
          height: 34,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                color: selected
                    ? Colors.white
                    : colorScheme.onSurface.withValues(alpha: 0.72),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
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
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 7.5, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 12.5, color: color),
              const SizedBox(width: 3.5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
              const SizedBox(width: 1.5),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 13,
                color: color.withValues(alpha: 0.75),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectPickerPopoverBody extends StatefulWidget {
  const _ProjectPickerPopoverBody({
    required this.knownProjects,
    required this.onSelect,
    required this.onCreateNew,
  });

  final List<String> knownProjects;
  final ValueChanged<String?> onSelect;
  final Future<void> Function(String name) onCreateNew;

  @override
  State<_ProjectPickerPopoverBody> createState() =>
      _ProjectPickerPopoverBodyState();
}

class _ProjectPickerPopoverBodyState extends State<_ProjectPickerPopoverBody> {
  final _newCtrl = TextEditingController();
  bool _creating = false;

  @override
  void dispose() {
    _newCtrl.dispose();
    super.dispose();
  }

  Future<void> _submitNew() async {
    final name = _newCtrl.text.trim();
    if (name.isEmpty) return;
    await widget.onCreateNew(name);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PopoverActionRow(
          icon: Icons.clear_rounded,
          color: Colors.grey,
          label: l10n.triageNoProject,
          onTap: () {
            Navigator.pop(context);
            widget.onSelect(null);
          },
        ),
        for (final proj in widget.knownProjects)
          PopoverActionRow(
            icon: Icons.folder_rounded,
            color: const Color(0xFF7C3AED),
            label: proj,
            onTap: () {
              Navigator.pop(context);
              widget.onSelect(proj);
            },
          ),
        const Divider(height: 0.6, thickness: 0.6),
        if (!_creating)
          PopoverActionRow(
            icon: Icons.create_new_folder_outlined,
            color: const Color(0xFF7C3AED),
            label: l10n.triageCreateProject,
            onTap: () => setState(() => _creating = true),
          )
        else
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _newCtrl,
                    autofocus: true,
                    onSubmitted: (_) => _submitNew(),
                    decoration: InputDecoration(
                      hintText: l10n.triageProjectNameHint,
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton.filled(
                  onPressed: _submitNew,
                  icon: const Icon(Icons.check_rounded, size: 18),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _EditTitlePopoverBody extends StatefulWidget {
  const _EditTitlePopoverBody({
    required this.initialText,
    required this.onSave,
  });

  final String initialText;
  final ValueChanged<String> onSave;

  @override
  State<_EditTitlePopoverBody> createState() => _EditTitlePopoverBodyState();
}

class _EditTitlePopoverBodyState extends State<_EditTitlePopoverBody> {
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

  void _save() {
    final clean = _ctrl.text.trim();
    if (clean.isNotEmpty) {
      widget.onSave(clean);
    }
    Navigator.pop(context);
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
            l10n.triageEditTextTitle,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _ctrl,
            autofocus: true,
            maxLines: 3,
            minLines: 1,
            onSubmitted: (_) => _save(),
            decoration: InputDecoration(hintText: l10n.triageEditTextHint),
          ),
          const SizedBox(height: 10),
          FilledButton(
            onPressed: _save,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              l10n.brainDumpBtnSave,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
