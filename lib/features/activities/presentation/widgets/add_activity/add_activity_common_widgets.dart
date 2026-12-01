import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/widgets/arabic_time_picker.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_prayer_hero_card.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.title, {super.key});
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(6, 18, 6, 8),
      child: Text(
        title,
        style: theme.textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: theme.colorScheme.onSurface.withValues(alpha: 0.56),
        ),
      ),
    );
  }
}

class GroupedCard extends StatelessWidget {
  const GroupedCard({
    super.key,
    required this.cardColor,
    required this.dividerColor,
    required this.children,
  });

  final Color cardColor;
  final Color dividerColor;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: dividerColor, width: 0.7),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

class SquircleIcon extends StatelessWidget {
  const SquircleIcon({super.key, required this.icon, required this.color});
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8.5),
      ),
      child: Icon(icon, size: 17, color: color),
    );
  }
}

class PrayerOptionChip extends StatelessWidget {
  const PrayerOptionChip({
    super.key,
    required this.phase,
    required this.isSelected,
    required this.onTap,
  });

  final PrayerPhase phase;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final visual = prayerPhaseVisual(phase);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? visual.color.withValues(alpha: 0.16)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? visual.color : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              visual.icon,
              size: 18,
              color: isSelected
                  ? visual.color
                  : Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.55),
            ),
            const SizedBox(height: 3),
            Text(
              phase.arabicName,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                color: isSelected ? visual.color : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FreeTaskChip extends StatelessWidget {
  const FreeTaskChip(
      {super.key, required this.isSelected, required this.onTap});
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color:
              isSelected ? color.withValues(alpha: 0.16) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 1.2,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.task_alt_rounded,
              size: 18,
              color: isSelected
                  ? color
                  : Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.55),
            ),
            const SizedBox(height: 3),
            Text(
              'حرة',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
                color: isSelected ? color : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SlidingTwoOptionBar<T> extends StatelessWidget {
  const SlidingTwoOptionBar({
    super.key,
    required this.firstValue,
    required this.firstLabel,
    required this.secondValue,
    required this.secondLabel,
    required this.selected,
    required this.onChanged,
  });

  final T firstValue;
  final String firstLabel;
  final T secondValue;
  final String secondLabel;
  final T selected;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final trackColor = isDark
        ? const Color(0xFF0A101D)
        : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.7);
    final pillColor = isDark ? const Color(0xFF1D2C46) : Colors.white;
    final idx = selected == secondValue ? 1 : 0;

    return Container(
      height: 38,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth / 2;
          return Stack(
            children: [
              AnimatedPositionedDirectional(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                start: idx * w,
                top: 0,
                bottom: 0,
                width: w,
                child: Container(
                  decoration: BoxDecoration(
                    color: pillColor,
                    borderRadius: BorderRadius.circular(9.5),
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        onChanged(firstValue);
                      },
                      child: Center(
                        child: Text(
                          firstLabel,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                idx == 0 ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        onChanged(secondValue);
                      },
                      child: Center(
                        child: Text(
                          secondLabel,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                idx == 1 ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class RepetitionSegmentedBar extends StatelessWidget {
  const RepetitionSegmentedBar({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ActivityRepetition selected;
  final ValueChanged<ActivityRepetition> onChanged;

  static const _items = [
    (value: ActivityRepetition.open, label: 'مفتوحة'),
    (value: ActivityRepetition.once, label: 'مرة'),
    (value: ActivityRepetition.daily, label: 'يومي'),
    (value: ActivityRepetition.weekly, label: 'أسبوعي'),
    (value: ActivityRepetition.monthly, label: 'شهري'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final trackColor = isDark
        ? const Color(0xFF0A101D)
        : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.7);
    final pillColor = isDark ? const Color(0xFF1D2C46) : Colors.white;
    final idx = _items
        .indexWhere((e) => e.value == selected)
        .clamp(0, _items.length - 1);

    return Container(
      height: 40,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: trackColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth / _items.length;
          return Stack(
            children: [
              AnimatedPositionedDirectional(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                start: idx * w,
                top: 0,
                bottom: 0,
                width: w,
                child: Container(
                  decoration: BoxDecoration(
                    color: pillColor,
                    borderRadius: BorderRadius.circular(9.5),
                  ),
                ),
              ),
              Row(
                children: _items.map((item) {
                  final isSelected = item.value == selected;
                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onChanged(item.value),
                      child: Center(
                        child: Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          );
        },
      ),
    );
  }
}

class IndependentTimeRow extends StatelessWidget {
  const IndependentTimeRow({
    super.key,
    required this.enabled,
    required this.time,
    required this.onToggle,
    required this.onPickTime,
  });

  final bool enabled;
  final TimeOfDay time;
  final ValueChanged<bool> onToggle;
  final VoidCallback onPickTime;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.42),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            Icons.schedule_rounded,
            size: 18,
            color: enabled
                ? colorScheme.primary
                : colorScheme.onSurface.withValues(alpha: 0.55),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'تحديد وقت بالساعة',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                ),
                if (enabled)
                  GestureDetector(
                    onTap: onPickTime,
                    child: Text(
                      'الساعة ${formatArabicTime(time)}  (تغيير)',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Switch.adaptive(value: enabled, onChanged: onToggle),
        ],
      ),
    );
  }
}
