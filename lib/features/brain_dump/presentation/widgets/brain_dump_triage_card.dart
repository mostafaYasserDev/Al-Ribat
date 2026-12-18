import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';
import '../../domain/brain_dump_item.dart';

/// Clean Apple/Telegram-style triage card with anchored popovers for editing
/// title, kind, linked prayer (before/after), schedule/repetition, and project.
class BrainDumpTriageCard extends StatelessWidget {
  const BrainDumpTriageCard({
    super.key,
    required this.suggestion,
    required this.knownProjects,
    required this.onChanged,
    required this.onRemove,
  });

  final TriageSuggestion suggestion;
  final List<String> knownProjects;
  final ValueChanged<TriageSuggestion> onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    final (kindLabel, accent, kindIcon) = switch (suggestion.kind) {
      BrainDumpKind.task => (
          'مهمة',
          const Color(0xFF007AFF),
          Icons.check_circle_outline_rounded,
        ),
      BrainDumpKind.contact => (
          'تواصل',
          const Color(0xFFFF9500),
          Icons.phone_in_talk_rounded,
        ),
      BrainDumpKind.thought => (
          'خاطرة',
          const Color(0xFF5856D6),
          Icons.lightbulb_outline_rounded,
        ),
    };

    final prayerLabel = suggestion.linkedPrayer == null
        ? 'بدون صلاة'
        : '${suggestion.activityType == ActivityType.beforePrayer ? 'قبل' : 'بعد'} ${suggestion.linkedPrayer!.arabicName}';

    final scheduleLabel = switch (suggestion.repetition) {
      ActivityRepetition.daily => 'يومي',
      ActivityRepetition.weekly => 'أسبوعي',
      ActivityRepetition.monthly => 'شهري',
      ActivityRepetition.open => 'مفتوح',
      ActivityRepetition.once => suggestion.isTomorrow ? 'غداً' : 'اليوم',
    };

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
                IconButton(
                  tooltip: 'إزالة',
                  visualDensity: VisualDensity.compact,
                  onPressed: () {
                    HapticFeedback.selectionClick();
                    onRemove();
                  },
                  icon: Icon(
                    Icons.close_rounded,
                    size: 18,
                    color: colorScheme.onSurface.withValues(alpha: 0.42),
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
                          : colorScheme.onSurface.withValues(alpha: 0.6),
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
                          : colorScheme.onSurface.withValues(alpha: 0.6),
                      onTap: () => _openSchedulePopover(ctx),
                    ),
                  ),
                ],
                if (knownProjects.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  Builder(
                    builder: (ctx) => _MetaPill(
                      icon: Icons.folder_outlined,
                      label: suggestion.projectName ?? 'مشروع',
                      color: suggestion.projectName != null
                          ? const Color(0xFF7C3AED)
                          : colorScheme.onSurface.withValues(alpha: 0.6),
                      onTap: () => _openProjectPopover(ctx),
                    ),
                  ),
                ],
              ],
            ),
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
            label: 'مهمة',
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(suggestion.copyWith(kind: BrainDumpKind.task));
            },
          ),
          PopoverActionRow(
            icon: Icons.phone_in_talk_rounded,
            color: const Color(0xFFFF9500),
            label: 'تواصل',
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(suggestion.copyWith(kind: BrainDumpKind.contact));
            },
          ),
          PopoverActionRow(
            icon: Icons.lightbulb_outline_rounded,
            color: const Color(0xFF5856D6),
            label: 'خاطرة / تأمل',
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
            label: 'بدون ربط بصلاة',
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
              label: 'بعد ${p.arabicName}',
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
              label: 'قبل ${p.arabicName}',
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
    HapticFeedback.lightImpact();
    showAnchoredPopover<void>(
      anchorCtx,
      width: 200,
      preferAbove: false,
      anchorRadius: 10,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PopoverActionRow(
            icon: Icons.today_rounded,
            color: const Color(0xFF34C759),
            label: 'اليوم (مرة واحدة)',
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
            label: 'غداً (مرة واحدة)',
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
            label: 'يومي',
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
            label: 'أسبوعي',
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(
                suggestion.copyWith(
                  repetition: ActivityRepetition.weekly,
                  isTomorrow: false,
                ),
              );
            },
          ),
          PopoverActionRow(
            icon: Icons.all_inclusive_rounded,
            color: const Color(0xFFFF9500),
            label: 'مفتوح (بلا موعد)',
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
      width: 220,
      preferAbove: false,
      anchorRadius: 10,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PopoverActionRow(
            icon: Icons.clear_rounded,
            color: Colors.grey,
            label: 'بدون مشروع',
            onTap: () {
              Navigator.pop(popCtx);
              onChanged(suggestion.copyWith(clearProjectName: true));
            },
          ),
          for (final proj in knownProjects)
            PopoverActionRow(
              icon: Icons.folder_rounded,
              color: const Color(0xFF7C3AED),
              label: proj,
              onTap: () {
                Navigator.pop(popCtx);
                onChanged(suggestion.copyWith(projectName: proj));
              },
            ),
        ],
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
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5.5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 13.5, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
              const SizedBox(width: 2),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 14,
                color: color.withValues(alpha: 0.75),
              ),
            ],
          ),
        ),
      ),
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
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'تعديل النص',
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
            decoration: const InputDecoration(hintText: 'اكتب النص…'),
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
            child: const Text(
              'حفظ',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

