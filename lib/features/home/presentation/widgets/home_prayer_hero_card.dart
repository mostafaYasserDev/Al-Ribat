import 'dart:async';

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
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Positioned.fill(
              child: _AmbientHorizonBackdrop(
                progress: progress,
                color: light ? colorScheme.primary : colorScheme.secondary,
                light: light,
              ),
            ),
            Padding(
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
                                color: light
                                    ? colorScheme.onSurface
                                    : Colors.white,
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
                  _SlidingPrayerDock(
                    prayers: todayPrayers,
                    selectedPhase: selectedPhase,
                    currentPhase: currentPhase,
                    light: light,
                    onSelectPhase: onSelectPhase,
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
                    decoration: BoxDecoration(
                      color: light
                          ? Colors.white.withValues(alpha: 0.78)
                          : Colors.black.withValues(alpha: 0.24),
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: (light
                                ? colorScheme.outlineVariant
                                : Colors.white12)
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
                                      localizedPrayerName(
                                          l10n, activePrayer.phase),
                                      localizedPrayerName(
                                          l10n, nextOfActive.phase),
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
                                  if (!(isToday &&
                                      selectedPhase == currentPhase))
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

/// Ambient dawn/horizon wash inside the hero card background itself, with a
/// whisper-thin breathing seam of light separating elapsed and remaining time.
class _AmbientHorizonBackdrop extends StatefulWidget {
  const _AmbientHorizonBackdrop({
    required this.progress,
    required this.color,
    required this.light,
  });

  final double progress;
  final Color color;
  final bool light;

  @override
  State<_AmbientHorizonBackdrop> createState() =>
      _AmbientHorizonBackdropState();
}

class _AmbientHorizonBackdropState extends State<_AmbientHorizonBackdrop>
    with SingleTickerProviderStateMixin {
  AnimationController? _breatheController;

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
      _breatheController ??= AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 3000),
      );
      if (!_breatheController!.isAnimating) {
        _breatheController!.repeat(reverse: true);
      }
    } else {
      _breatheController?.stop();
    }
  }

  @override
  void dispose() {
    _breatheController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return RepaintBoundary(
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(
          begin: 0.0,
          end: widget.progress.clamp(0.0, 1.0),
        ),
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
        builder: (_, smoothProgress, __) {
          if (disabled || _breatheController == null) {
            return CustomPaint(
              painter: _AmbientHorizonPainter(
                progress: smoothProgress,
                color: widget.color,
                light: widget.light,
                isRtl: isRtl,
                pulse: 0.65,
              ),
            );
          }
          return AnimatedBuilder(
            animation: _breatheController!,
            builder: (_, __) => CustomPaint(
              painter: _AmbientHorizonPainter(
                progress: smoothProgress,
                color: widget.color,
                light: widget.light,
                isRtl: isRtl,
                pulse: Curves.easeInOut.transform(_breatheController!.value),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AmbientHorizonPainter extends CustomPainter {
  const _AmbientHorizonPainter({
    required this.progress,
    required this.color,
    required this.light,
    required this.isRtl,
    required this.pulse,
  });

  final double progress;
  final Color color;
  final bool light;
  final bool isRtl;
  final double pulse;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0.005) return;

    final fillW = (size.width * progress).clamp(0.0, size.width);
    final startX = isRtl ? (size.width - fillW) : 0.0;
    final seamX = isRtl ? startX : fillW;

    // 1. Soft translucent dawn/horizon wash over the elapsed portion
    final washRect = Rect.fromLTWH(startX, 0, fillW, size.height);
    final washAlpha = light ? 0.105 : 0.18;
    canvas.drawRect(
      washRect,
      Paint()
        ..shader = LinearGradient(
          begin: isRtl ? Alignment.centerRight : Alignment.centerLeft,
          end: isRtl ? Alignment.centerLeft : Alignment.centerRight,
          colors: [
            color.withValues(alpha: washAlpha * 0.65),
            color.withValues(alpha: washAlpha),
          ],
        ).createShader(washRect),
    );

    if (progress >= 0.995) return;

    // 2. Soft diffused light aura trailing just behind the horizon seam
    final auraWidth = 28.0 + (pulse * 12.0);
    final auraLeft = isRtl ? seamX : (seamX - auraWidth);
    final auraRect = Rect.fromLTWH(auraLeft, 0, auraWidth, size.height);
    canvas.drawRect(
      auraRect,
      Paint()
        ..shader = LinearGradient(
          begin: isRtl ? Alignment.centerLeft : Alignment.centerRight,
          end: isRtl ? Alignment.centerRight : Alignment.centerLeft,
          colors: [
            color.withValues(
                alpha: (light ? 0.13 : 0.22) * (0.7 + 0.3 * pulse)),
            color.withValues(alpha: 0.0),
          ],
        ).createShader(auraRect),
    );

    // 3. Whisper-thin breathing vertical seam of light fading top & bottom
    final seamRect = Rect.fromLTWH(seamX - 0.9, 0, 1.8, size.height);
    canvas.drawRect(
      seamRect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.0),
            color.withValues(
                alpha: (light ? 0.34 : 0.55) * (0.65 + 0.35 * pulse)),
            color.withValues(
                alpha: (light ? 0.34 : 0.55) * (0.65 + 0.35 * pulse)),
            color.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.25, 0.75, 1.0],
        ).createShader(seamRect),
    );
  }

  @override
  bool shouldRepaint(covariant _AmbientHorizonPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.light != light ||
        oldDelegate.isRtl != isRtl ||
        oldDelegate.pulse != pulse;
  }
}
