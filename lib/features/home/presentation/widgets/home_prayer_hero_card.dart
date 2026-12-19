import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/arabic_duration.dart';
import '../../../../core/theme/prayer_phase_theme.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/focus/domain/focus_time_formatter.dart';
import 'package:al_ribat/features/focus/presentation/focus_sessions_screen.dart';
import 'package:al_ribat/features/focus/presentation/widgets/animated_timer_digits.dart';
import 'package:al_ribat/features/prayer/domain/prayer_phase.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

String localizedPrayerName(AppLocalizations l10n, PrayerPhase phase) =>
    switch (phase) {
      PrayerPhase.fajr => l10n.prayerFajr,
      PrayerPhase.dhuhr => l10n.prayerDhuhr,
      PrayerPhase.asr => l10n.prayerAsr,
      PrayerPhase.maghrib => l10n.prayerMaghrib,
      PrayerPhase.isha => l10n.prayerIsha,
    };

String formatLocalizedDuration(Duration d, String languageCode) {
  final isRtlScript = languageCode == 'ar' || languageCode == 'ur';
  if (isRtlScript) {
    return ArabicTimeFormatter.formatRemaining(d);
  }
  final totalMinutes = d.inMinutes.abs();
  final hours = totalMinutes ~/ 60;
  final minutes = totalMinutes.remainder(60);
  if (hours > 0 && minutes > 0) return '${hours}h ${minutes}m';
  if (hours > 0) return '${hours}h';
  return '${minutes}m';
}

/// Distinct icon & signature color for each prayer phase.
({IconData icon, Color color}) prayerPhaseVisual(PrayerPhase phase) {
  switch (phase) {
    case PrayerPhase.fajr:
      return (icon: Icons.wb_twilight_rounded, color: const Color(0xFF3B82F6));
    case PrayerPhase.dhuhr:
      return (icon: Icons.light_mode_rounded, color: const Color(0xFFF59E0B));
    case PrayerPhase.asr:
      return (icon: Icons.brightness_6_rounded, color: const Color(0xFFFF9500));
    case PrayerPhase.maghrib:
      return (icon: Icons.nights_stay_rounded, color: const Color(0xFFF43F5E));
    case PrayerPhase.isha:
      return (icon: Icons.dark_mode_rounded, color: const Color(0xFF7C3AED));
  }
}

String formatPrayerInterval(
  DateTime start,
  DateTime end, {
  String languageCode = 'ar',
}) {
  var diff = end.difference(start);
  if (diff.isNegative) {
    diff += const Duration(days: 1);
  }
  final hours = diff.inHours;
  final minutes = diff.inMinutes.remainder(60);
  final isRtlScript = languageCode == 'ar' || languageCode == 'ur';
  final hUnit = isRtlScript ? 'س' : 'h';
  final mUnit = isRtlScript ? 'د' : 'm';
  if (hours > 0 && minutes > 0) return '$hours$hUnit $minutes$mUnit';
  if (hours > 0) return '$hours$hUnit';
  return '$minutes$mUnit';
}

class HomePrayerHeroCard extends StatelessWidget {
  const HomePrayerHeroCard({
    super.key,
    required this.schedule,
    required this.currentPrayer,
    required this.nextPrayer,
    required this.currentPhase,
    required this.selectedPhase,
    required this.activities,
    required this.selectedDate,
    required this.todayStr,
    required this.onSelectPhase,
  });

  final PrayerSchedule schedule;
  final PrayerTime currentPrayer;
  final PrayerTime nextPrayer;
  final PrayerPhase currentPhase;
  final PrayerPhase selectedPhase;
  final List<ActivityItem> activities;
  final DateTime selectedDate;
  final String todayStr;
  final ValueChanged<PrayerPhase> onSelectPhase;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isToday = selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;
    final isPostMidnightIsha = isToday &&
        schedule.today.isNotEmpty &&
        currentPrayer.phase == PrayerPhase.isha &&
        now.isBefore(schedule.today.first.time);
    final effectiveCurrent = isPostMidnightIsha
        ? (schedule.yesterdayIsha ??
            PrayerTime(
              phase: PrayerPhase.isha,
              time: DateTime(
                currentPrayer.time.year,
                currentPrayer.time.month,
                currentPrayer.time.day - 1,
                currentPrayer.time.hour,
                currentPrayer.time.minute,
              ),
            ))
        : currentPrayer;
    final remaining = nextPrayer.time.difference(now);
    final totalSpan = nextPrayer.time.difference(effectiveCurrent.time);
    final elapsed = now.difference(effectiveCurrent.time);
    final double progress = (isToday && totalSpan.inSeconds > 0)
        ? (elapsed.inSeconds / totalSpan.inSeconds).clamp(0.0, 1.0)
        : 0.0;

    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final localeTag = Localizations.localeOf(context).toLanguageTag();
    final langCode = Localizations.localeOf(context).languageCode;
    final light = theme.brightness == Brightness.light;
    final colorScheme = theme.colorScheme;

    final gradientColors = light
        ? currentPrayer.phase.lightGradient
        : currentPrayer.phase.gradient;
    final currentVisual = prayerPhaseVisual(currentPrayer.phase);

    final todayPrayers = schedule.today;
    final activePrayer = todayPrayers.firstWhere(
      (p) => p.phase == selectedPhase,
      orElse: () => currentPrayer,
    );
    final activeIdx = todayPrayers.indexWhere((p) => p.phase == selectedPhase);
    final PrayerTime nextOfActive =
        (activeIdx >= 0 && activeIdx < todayPrayers.length - 1)
            ? todayPrayers[activeIdx + 1]
            : schedule.tomorrowFajr;
    final intervalStr = formatPrayerInterval(
      activePrayer.time,
      nextOfActive.time,
      languageCode: langCode,
    );

    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          border: Border.all(
            color: light
                ? colorScheme.primary.withValues(alpha: 0.14)
                : Colors.white.withValues(alpha: 0.1),
            width: 0.8,
          ),
          boxShadow: [
            BoxShadow(
              color: (light ? Colors.blueGrey.shade200 : Colors.black)
                  .withValues(alpha: light ? 0.25 : 0.35),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: light
                        ? currentVisual.color.withValues(alpha: 0.15)
                        : Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    currentVisual.icon,
                    size: 21,
                    color: light ? currentVisual.color : Colors.white,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.homeRibatAfterPrayer(
                          localizedPrayerName(l10n, currentPrayer.phase),
                        ),
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: light ? colorScheme.onSurface : Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (isToday)
                        _LivePrayerCountdown(
                          targetTime: nextPrayer.time,
                          fallbackRemaining: remaining,
                          nextPrayerName:
                              localizedPrayerName(l10n, nextPrayer.phase),
                          baseColor: light
                              ? colorScheme.primary
                              : Colors.amber.shade200,
                          light: light,
                        )
                      else
                        Text(
                          DateFormat('EEEE d MMMM', localeTag)
                              .format(selectedDate),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: light
                                ? colorScheme.primary
                                : Colors.amber.shade200,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _CleanProgressBar(
              progress: progress,
              color: light ? colorScheme.primary : colorScheme.secondary,
              trackColor: light
                  ? colorScheme.primary.withValues(alpha: 0.12)
                  : Colors.white24,
            ),
            const SizedBox(height: 12),
            _SlidingPrayerDock(
              prayers: todayPrayers,
              selectedPhase: selectedPhase,
              currentPhase: currentPhase,
              light: light,
              onSelectPhase: onSelectPhase,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
              decoration: BoxDecoration(
                color: light
                    ? Colors.white.withValues(alpha: 0.78)
                    : Colors.black.withValues(alpha: 0.24),
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: (light ? colorScheme.outlineVariant : Colors.white12)
                      .withValues(alpha: 0.4),
                  width: 0.6,
                ),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: Row(
                  key: ValueKey(selectedPhase),
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      size: 16,
                      color: light ? colorScheme.primary : Colors.amber,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: l10n.homeFromToPrayer(
                                localizedPrayerName(l10n, activePrayer.phase),
                                localizedPrayerName(l10n, nextOfActive.phase),
                              ),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: light
                                    ? colorScheme.onSurface
                                    : Colors.white,
                              ),
                            ),
                            TextSpan(
                              text: intervalStr,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: light
                                    ? colorScheme.primary
                                    : Colors.amber.shade200,
                              ),
                            ),
                            if (!(isToday && selectedPhase == currentPhase))
                              TextSpan(
                                text:
                                    '  (${DateFormat.jm(localeTag).format(nextOfActive.time)})',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: light
                                      ? colorScheme.onSurfaceVariant
                                      : Colors.white70,
                                ),
                              ),
                          ],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlidingPrayerDock extends StatelessWidget {
  const _SlidingPrayerDock({
    required this.prayers,
    required this.selectedPhase,
    required this.currentPhase,
    required this.light,
    required this.onSelectPhase,
  });

  final List<PrayerTime> prayers;
  final PrayerPhase selectedPhase;
  final PrayerPhase currentPhase;
  final bool light;
  final ValueChanged<PrayerPhase> onSelectPhase;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final selectedIdx =
        prayers.indexWhere((p) => p.phase == selectedPhase).clamp(0, 4);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: light
            ? Colors.white.withValues(alpha: 0.88)
            : Colors.black.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(17),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final segWidth = constraints.maxWidth / prayers.length;
          return SizedBox(
            height: 70,
            child: Stack(
              children: [
                AnimatedPositionedDirectional(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  start: selectedIdx * segWidth,
                  top: 0,
                  bottom: 0,
                  width: segWidth,
                  child: Container(
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(13),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.primary.withValues(alpha: 0.28),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: prayers.map((prayer) {
                    final isSelected = prayer.phase == selectedPhase;
                    final isNow = prayer.phase == currentPhase;
                    final visual = prayerPhaseVisual(prayer.phase);

                    return Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          if (isSelected) return;
                          HapticFeedback.selectionClick();
                          onSelectPhase(prayer.phase);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              visual.icon,
                              size: 19,
                              color: isSelected
                                  ? colorScheme.onPrimary
                                  : visual.color,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              localizedPrayerName(
                                AppLocalizations.of(context),
                                prayer.phase,
                              ),
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: isSelected || isNow
                                    ? FontWeight.w800
                                    : FontWeight.w600,
                                color: isSelected
                                    ? colorScheme.onPrimary
                                    : (light
                                        ? colorScheme.onSurface
                                        : Colors.white),
                              ),
                            ),
                            const SizedBox(height: 1),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (isNow)
                                  Container(
                                    width: 5,
                                    height: 5,
                                    margin: const EdgeInsetsDirectional.only(
                                      end: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? colorScheme.onPrimary
                                          : const Color(0xFF34C759),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                Text(
                                  DateFormat(
                                    'h:mm',
                                    Localizations.localeOf(context)
                                        .toLanguageTag(),
                                  ).format(prayer.time),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.normal,
                                    color: isSelected
                                        ? colorScheme.onPrimary
                                            .withValues(alpha: 0.9)
                                        : (light
                                            ? colorScheme.onSurfaceVariant
                                            : Colors.white70),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Isolated live countdown ticking every second via wall-clock [DateTime.now],
/// wrapped in [RepaintBoundary] so the Home screen never rebuilds on ticks.
class _LivePrayerCountdown extends StatefulWidget {
  const _LivePrayerCountdown({
    required this.targetTime,
    required this.fallbackRemaining,
    required this.nextPrayerName,
    required this.baseColor,
    required this.light,
  });

  final DateTime targetTime;
  final Duration fallbackRemaining;
  final String nextPrayerName;
  final Color baseColor;
  final bool light;

  @override
  State<_LivePrayerCountdown> createState() => _LivePrayerCountdownState();
}

class _LivePrayerCountdownState extends State<_LivePrayerCountdown> {
  Timer? _timer;
  late Duration _remaining;

  Duration _computeRemaining() {
    final diff = widget.targetTime.difference(DateTime.now());
    if (diff.isNegative) {
      return widget.fallbackRemaining.isNegative
          ? Duration.zero
          : widget.fallbackRemaining;
    }
    return diff;
  }

  @override
  void initState() {
    super.initState();
    _remaining = _computeRemaining();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      final next = _computeRemaining();
      if (next.inSeconds != _remaining.inSeconds) {
        setState(() => _remaining = next);
      }
    });
  }

  @override
  void didUpdateWidget(covariant _LivePrayerCountdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetTime != widget.targetTime) {
      _remaining = _computeRemaining();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Color _urgencyColor() {
    final mins = _remaining.inMinutes;
    if (mins < 10) return const Color(0xFFDC2626);
    if (mins < 30) return const Color(0xFFD97706);
    return widget.baseColor;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = _urgencyColor();
    final sec = _remaining.inSeconds.clamp(0, 86400);
    final formatted = FocusTimeFormatter.formatCountdown(sec);
    final disableAnimations = MediaQuery.disableAnimationsOf(context);

    return RepaintBoundary(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            HapticFeedback.selectionClick();
            Navigator.of(context).push(
              CupertinoPageRoute<void>(
                builder: (_) => const FocusSessionsScreen(),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Wrap(
              spacing: 7,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: widget.light ? 0.12 : 0.18),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color:
                          accent.withValues(alpha: widget.light ? 0.24 : 0.30),
                      width: 0.7,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _PulseDot(
                        color: accent,
                        urgent: _remaining.inMinutes < 10,
                        disableAnimations: disableAnimations,
                      ),
                      const SizedBox(width: 6),
                      AnimatedTimerDigits(
                        displayTime: formatted,
                        isActive: true,
                        isPaused: false,
                        countUp: false,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                          color: accent,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  l10n.homeUntilAdhanLabel(widget.nextPrayerName),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: widget.light
                        ? Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.68)
                        : Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PulseDot extends StatefulWidget {
  const _PulseDot({
    required this.color,
    required this.urgent,
    required this.disableAnimations,
  });

  final Color color;
  final bool urgent;
  final bool disableAnimations;

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(covariant _PulseDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.disableAnimations != widget.disableAnimations ||
        oldWidget.urgent != widget.urgent) {
      _sync();
    }
  }

  void _sync() {
    if (widget.disableAnimations) {
      _controller?.stop();
      return;
    }
    final duration = Duration(milliseconds: widget.urgent ? 850 : 1500);
    if (_controller == null) {
      _controller = AnimationController(vsync: this, duration: duration)
        ..repeat(reverse: true);
    } else {
      _controller!.duration = duration;
      if (!_controller!.isAnimating) {
        _controller!.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: 6.5,
      height: 6.5,
      decoration: BoxDecoration(
        color: widget.color,
        shape: BoxShape.circle,
      ),
    );

    if (widget.disableAnimations || _controller == null) {
      return dot;
    }

    return AnimatedBuilder(
      animation: _controller!,
      builder: (_, child) {
        final t = Curves.easeInOut.transform(_controller!.value);
        return SizedBox(
          width: 11,
          height: 11,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 6.5 + (t * 4.5),
                height: 6.5 + (t * 4.5),
                decoration: BoxDecoration(
                  color: widget.color.withValues(alpha: 0.38 * (1.0 - t)),
                  shape: BoxShape.circle,
                ),
              ),
              child!,
            ],
          ),
        );
      },
      child: dot,
    );
  }
}

/// Clean continuous capsule progress bar with a traveling organic elastic
/// pulse that swells smoothly from start to tip and gently nudges the tip
/// forward with damped recoil before resting calmly until the next beat.
class _CleanProgressBar extends StatefulWidget {
  const _CleanProgressBar({
    required this.progress,
    required this.color,
    required this.trackColor,
  });

  final double progress;
  final Color color;
  final Color trackColor;

  @override
  State<_CleanProgressBar> createState() => _CleanProgressBarState();
}

class _CleanProgressBarState extends State<_CleanProgressBar>
    with SingleTickerProviderStateMixin {
  AnimationController? _pulse;

  @override
  void initState() {
    super.initState();
    _sync(listenDisabled: false);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync(listenDisabled: true);
  }

  void _sync({required bool listenDisabled}) {
    final disabled = listenDisabled && MediaQuery.disableAnimationsOf(context);
    if (!disabled) {
      _pulse ??= AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 5200),
      );
      if (!_pulse!.isAnimating) {
        _pulse!.repeat();
      }
    } else {
      _pulse?.stop();
    }
  }

  @override
  void dispose() {
    _pulse?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return RepaintBoundary(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0.0, end: widget.progress.clamp(0.0, 1.0)),
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeOutCubic,
        builder: (_, val, __) {
          if (disabled || _pulse == null) {
            return SizedBox(
              height: 16,
              width: double.infinity,
              child: CustomPaint(
                painter: _CleanProgressPainter(
                  progress: val,
                  color: widget.color,
                  trackColor: widget.trackColor,
                  cyclePhase: -1.0,
                  isRtl: isRtl,
                ),
              ),
            );
          }
          return AnimatedBuilder(
            animation: _pulse!,
            builder: (_, __) => SizedBox(
              height: 16,
              width: double.infinity,
              child: CustomPaint(
                painter: _CleanProgressPainter(
                  progress: val,
                  color: widget.color,
                  trackColor: widget.trackColor,
                  cyclePhase: _pulse!.value,
                  isRtl: isRtl,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CleanProgressPainter extends CustomPainter {
  const _CleanProgressPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.cyclePhase,
    required this.isRtl,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double cyclePhase;
  final bool isRtl;

  @override
  void paint(Canvas canvas, Size size) {
    const baseHeight = 6.0;
    const baseHalf = baseHeight / 2;
    const maxBulge = 3.1; // smooth organic swell 6.0 -> ~12.2px
    final centerY = size.height / 2;

    // 1. Calm recessed capsule track
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, centerY - baseHalf, size.width, baseHeight),
        const Radius.circular(baseHalf),
      ),
      Paint()
        ..color = trackColor
        ..isAntiAlias = true,
    );

    final baseFillW = (size.width * progress).clamp(0.0, size.width);
    if (baseFillW <= 1.0) return;

    // Slow, weighty organic pulse: builds up hesitantly, travels with
    // effort, gently presses the tip forward, then settles calmly.
    const travelEnd = 0.62;
    const nudgeStart = 0.56;
    const nudgeEnd = 0.84;

    final hasPulse = cyclePhase >= 0.0 && baseFillW > 14.0;
    double pulseU = -1.0;
    double pulseStrength = 0.0;
    double tipPush = 0.0;

    if (hasPulse) {
      if (cyclePhase <= travelEnd) {
        final rawT = (cyclePhase / travelEnd).clamp(0.0, 1.0);
        // Effortful slow start that gathers weight before easing into the tip.
        pulseU = const Cubic(0.58, 0.02, 0.28, 1.0).transform(rawT);
        final envIn = math.pow((rawT / 0.22).clamp(0.0, 1.0), 1.4).toDouble();
        final envOut =
            math.pow(((1.0 - rawT) / 0.24).clamp(0.0, 1.0), 1.2).toDouble();
        pulseStrength = math.min(envIn, envOut);
      }

      if (cyclePhase >= nudgeStart && cyclePhase <= nudgeEnd) {
        final p = (cyclePhase - nudgeStart) / (nudgeEnd - nudgeStart);
        // Single slow, cushioned push (+4.5px) with gentle settle (no bounce).
        final pushWave = math.sin(p * math.pi);
        tipPush = 4.5 * math.pow(pushWave, 1.6).toDouble();
      }
    }

    final fillW = (baseFillW + tipPush).clamp(0.0, size.width);
    final edgeStartX = isRtl ? size.width : 0.0;
    final dir = isRtl ? -1.0 : 1.0;
    final tipX = edgeStartX + (dir * fillW);

    // 2. Soft diffused glow tucked cleanly beneath the bulge
    final pulseDist = pulseU >= 0.0 ? (pulseU * fillW) : -1.0;
    final luminousColor = Color.lerp(color, const Color(0xFF47B887), 0.50)!;
    if (hasPulse && pulseStrength > 0.05 && pulseDist >= 0.0) {
      final bulgeX = edgeStartX + (dir * pulseDist);
      canvas.drawCircle(
        Offset(bulgeX, centerY),
        10.0 * (0.65 + 0.35 * pulseStrength),
        Paint()
          ..color = luminousColor.withValues(alpha: 0.16 * pulseStrength)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7)
          ..isAntiAlias = true,
      );
    }

    // 3. Build ultra-smooth anti-aliased spline path (120 samples, wider sigma)
    const samples = 120;
    const sigma = 22.0;
    double halfHeightAt(double s) {
      if (!hasPulse || pulseStrength <= 0.01) return baseHalf;
      final d = s - pulseDist;
      final gaussian = math.exp(-(d * d) / (2 * sigma * sigma));
      return baseHalf + (maxBulge * pulseStrength * gaussian);
    }

    final path = Path();
    final startHalf = halfHeightAt(0.0);
    final tipHalf = halfHeightAt(fillW);

    final firstX = edgeStartX + (dir * math.min(startHalf, fillW * 0.4));
    path.moveTo(firstX, centerY - startHalf);

    // Smooth quadratic-interpolated top edge
    var prevTop = Offset(firstX, centerY - startHalf);
    for (var i = 1; i < samples; i++) {
      final s = (i / samples) * fillW;
      final curr = Offset(edgeStartX + (dir * s), centerY - halfHeightAt(s));
      final mid =
          Offset((prevTop.dx + curr.dx) / 2, (prevTop.dy + curr.dy) / 2);
      path.quadraticBezierTo(prevTop.dx, prevTop.dy, mid.dx, mid.dy);
      prevTop = curr;
    }

    // Smooth rounded tip cap
    final tipBodyX = edgeStartX + (dir * math.max(0.0, fillW - tipHalf));
    path.lineTo(tipBodyX, centerY - tipHalf);
    path.quadraticBezierTo(tipX, centerY - tipHalf, tipX, centerY);
    path.quadraticBezierTo(
        tipX, centerY + tipHalf, tipBodyX, centerY + tipHalf);

    // Smooth quadratic-interpolated bottom edge
    var prevBot = Offset(tipBodyX, centerY + tipHalf);
    for (var i = samples - 1; i >= 1; i--) {
      final s = (i / samples) * fillW;
      final curr = Offset(edgeStartX + (dir * s), centerY + halfHeightAt(s));
      final mid =
          Offset((prevBot.dx + curr.dx) / 2, (prevBot.dy + curr.dy) / 2);
      path.quadraticBezierTo(prevBot.dx, prevBot.dy, mid.dx, mid.dy);
      prevBot = curr;
    }

    // Smooth rounded start cap
    path.lineTo(firstX, centerY + startHalf);
    path.quadraticBezierTo(
        edgeStartX, centerY + startHalf, edgeStartX, centerY);
    path.quadraticBezierTo(
        edgeStartX, centerY - startHalf, firstX, centerY - startHalf);
    path.close();

    // 4. Fill with natural harmonious emerald tone (no harsh neon band)
    final fillBounds = isRtl
        ? Rect.fromLTWH(tipX, centerY - 8, fillW, 16)
        : Rect.fromLTWH(0, centerY - 8, fillW, 16);

    final Shader fillShader;
    if (hasPulse && pulseStrength > 0.05 && pulseU >= 0.0) {
      final peakStop = (isRtl ? (1.0 - pulseU) : pulseU).clamp(0.06, 0.94);
      final s0 = (peakStop - 0.24).clamp(0.0, 1.0);
      final s2 = (peakStop + 0.24).clamp(0.0, 1.0);
      final peakColor = Color.lerp(color, luminousColor, 0.56 * pulseStrength)!;
      fillShader = LinearGradient(
        colors: [color, color, peakColor, color, color],
        stops: [0.0, s0, peakStop, s2, 1.0],
      ).createShader(fillBounds);
    } else {
      fillShader = LinearGradient(
        colors: isRtl
            ? [color, color.withValues(alpha: 0.84)]
            : [color.withValues(alpha: 0.84), color],
      ).createShader(fillBounds);
    }

    canvas.drawPath(
      path,
      Paint()
        ..shader = fillShader
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(covariant _CleanProgressPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.cyclePhase != cyclePhase ||
        oldDelegate.isRtl != isRtl;
  }
}
