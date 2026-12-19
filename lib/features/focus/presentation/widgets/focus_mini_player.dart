import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/l10n/app_localizations.dart';

import '../../application/active_focus_notifier.dart';
import '../../domain/active_focus_state.dart';
import '../../domain/focus_time_formatter.dart';
import 'focus_full_screen_zen.dart';

class FocusMiniPlayer extends ConsumerWidget {
  const FocusMiniPlayer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeFocusProvider);
    if (active == null) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final totalSec = active.plannedSeconds.clamp(1, double.infinity);
    final progress = active.mode == FocusSessionMode.openStopwatch
        ? 1.0
        : (active.elapsedSeconds / totalSec).clamp(0.0, 1.0);

    final secondsToDisplay = active.mode == FocusSessionMode.openStopwatch
        ? active.elapsedSeconds
        : active.remainingSeconds;
    final displayTime = FocusTimeFormatter.formatCountdown(secondsToDisplay);
    final accent = active.isPaused ? Colors.orange : colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color:
                  colorScheme.surfaceContainerHighest.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.14),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
              border: Border.all(
                color: accent.withValues(alpha: 0.42),
                width: 1.2,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => FocusFullScreenZen.open(context),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 9, 10, 8),
                      child: Row(
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween<double>(end: progress),
                            duration: const Duration(milliseconds: 450),
                            curve: Curves.easeOutCubic,
                            builder: (context, animProgress, _) {
                              return Stack(
                                alignment: Alignment.center,
                                children: [
                                  SizedBox(
                                    width: 34,
                                    height: 34,
                                    child: CircularProgressIndicator(
                                      value: animProgress,
                                      strokeWidth: 3,
                                      color: accent,
                                      backgroundColor: colorScheme
                                          .outlineVariant
                                          .withValues(alpha: 0.3),
                                    ),
                                  ),
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 200),
                                    child: Icon(
                                      active.isPaused
                                          ? Icons.pause_rounded
                                          : (active.mode ==
                                                  FocusSessionMode.untilPrayer
                                              ? Icons.mosque_rounded
                                              : Icons.timer_rounded),
                                      key: ValueKey(active.isPaused),
                                      size: 16,
                                      color: accent,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  active.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 200),
                                  child: Text(
                                    active.isPaused
                                        ? AppLocalizations.of(context)
                                            .focusMiniPaused
                                        : (active.linkedActivityTitle ??
                                            AppLocalizations.of(context)
                                                .focusMiniActive),
                                    key: ValueKey(active.isPaused),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: colorScheme.onSurfaceVariant,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              displayTime,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                                color: accent,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            icon: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 180),
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(scale: anim, child: child),
                              child: Icon(
                                active.isPaused
                                    ? Icons.play_arrow_rounded
                                    : Icons.pause_rounded,
                                key: ValueKey(active.isPaused),
                                size: 22,
                                color: accent,
                              ),
                            ),
                            onPressed: () {
                              HapticFeedback.selectionClick();
                              if (active.isPaused) {
                                ref
                                    .read(activeFocusProvider.notifier)
                                    .resumeSession();
                              } else {
                                ref
                                    .read(activeFocusProvider.notifier)
                                    .pauseSession();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    if (active.mode != FocusSessionMode.openStopwatch)
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(end: progress),
                        duration: const Duration(milliseconds: 450),
                        curve: Curves.easeOutCubic,
                        builder: (context, animProgress, _) {
                          return LinearProgressIndicator(
                            value: animProgress,
                            minHeight: 2.8,
                            backgroundColor: colorScheme.outlineVariant
                                .withValues(alpha: 0.2),
                            valueColor: AlwaysStoppedAnimation<Color>(accent),
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
