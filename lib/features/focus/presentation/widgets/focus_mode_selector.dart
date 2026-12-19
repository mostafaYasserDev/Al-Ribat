import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' hide TextDirection;

import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/active_focus_state.dart';
import '../../domain/focus_time_formatter.dart';

/// Instant Apple-style sliding segmented control for switching focus modes.
class FocusModeSelector extends StatelessWidget {
  const FocusModeSelector({
    super.key,
    required this.selectedMode,
    required this.onSelect,
    this.nextPrayerName,
    this.nextPrayerTime,
    this.remainingPrayerMinutes,
  });

  final FocusSessionMode selectedMode;
  final ValueChanged<FocusSessionMode> onSelect;
  final String? nextPrayerName;
  final DateTime? nextPrayerTime;
  final int? remainingPrayerMinutes;

  List<({FocusSessionMode mode, String label, IconData icon})> _modes(
    AppLocalizations l10n,
  ) =>
      [
        (
          mode: FocusSessionMode.untilPrayer,
          label: l10n.focusModeUntilPrayer,
          icon: Icons.mosque_rounded,
        ),
        (
          mode: FocusSessionMode.customTimer,
          label: l10n.focusModeTimer,
          icon: Icons.timer_outlined,
        ),
        (
          mode: FocusSessionMode.openStopwatch,
          label: l10n.focusModeOpen,
          icon: Icons.all_inclusive_rounded,
        ),
      ];

  FocusSessionMode get _effectiveMode =>
      selectedMode == FocusSessionMode.pomodoro
          ? FocusSessionMode.customTimer
          : selectedMode;

  String _subtitle(BuildContext context, AppLocalizations l10n) {
    final localeCode = Localizations.localeOf(context).languageCode;
    switch (_effectiveMode) {
      case FocusSessionMode.untilPrayer:
        if (nextPrayerName != null &&
            nextPrayerTime != null &&
            remainingPrayerMinutes != null) {
          final formatted =
              DateFormat('hh:mm a', localeCode).format(nextPrayerTime!);
          final readable = FocusTimeFormatter.formatDurationReadable(
              remainingPrayerMinutes!);
          return l10n.focusModeUntilDesc(nextPrayerName!, formatted, readable);
        }
        return l10n.focusModeUntilFallback;
      case FocusSessionMode.pomodoro:
      case FocusSessionMode.customTimer:
        return l10n.focusModeTimerDesc;
      case FocusSessionMode.openStopwatch:
        return l10n.focusModeOpenDesc;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final modes = _modes(l10n);
    final subtitle = _subtitle(context, l10n);
    final isDark = theme.brightness == Brightness.dark;
    final trackColor = isDark
        ? const Color(0xFF0A101D)
        : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.72);
    final pillColor = isDark ? const Color(0xFF1D2C46) : Colors.white;
    final selectedIndex = modes
        .indexWhere((m) => m.mode == _effectiveMode)
        .clamp(0, modes.length - 1);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 46,
            padding: const EdgeInsets.all(3.5),
            decoration: BoxDecoration(
              color: trackColor,
              borderRadius: BorderRadius.circular(14),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final segmentWidth = constraints.maxWidth / modes.length;
                return Stack(
                  children: [
                    AnimatedPositionedDirectional(
                      duration: const Duration(milliseconds: 240),
                      curve: Curves.easeOutCubic,
                      start: selectedIndex * segmentWidth,
                      top: 0,
                      bottom: 0,
                      width: segmentWidth,
                      child: Container(
                        decoration: BoxDecoration(
                          color: pillColor,
                          borderRadius: BorderRadius.circular(10.5),
                          boxShadow: isDark
                              ? null
                              : [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.07),
                                    blurRadius: 6,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                        ),
                      ),
                    ),
                    Row(
                      children: modes.map((item) {
                        final isSelected = item.mode == _effectiveMode;
                        return Expanded(
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              if (isSelected) return;
                              HapticFeedback.selectionClick();
                              onSelect(item.mode);
                            },
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    item.icon,
                                    size: 16,
                                    color: isSelected
                                        ? theme.colorScheme.primary
                                        : theme.colorScheme.onSurface
                                            .withValues(alpha: 0.55),
                                  ),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Text(
                                      item.label,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        fontSize: 13,
                                        fontWeight: isSelected
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isSelected
                                            ? theme.colorScheme.onSurface
                                            : theme.colorScheme.onSurface
                                                .withValues(alpha: 0.62),
                                      ),
                                    ),
                                  ),
                                ],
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
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            child: Text(
              subtitle,
              key: ValueKey(subtitle),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 12,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.58),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
