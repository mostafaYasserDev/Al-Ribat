import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A panoramic, poetic sky arc representing the elapsed and remaining journey
/// between the current prayer and the next adhan.
///
/// Displays a luminous crescent moon with twinkling stars during night phases
/// (Maghrib / Isha) and a warm golden sun during daytime phases.
class CelestialPrayerArc extends StatefulWidget {
  const CelestialPrayerArc({
    super.key,
    required this.progress,
    required this.isNight,
    required this.startTimeLabel,
    required this.endTimeLabel,
    required this.accentColor,
    required this.light,
  });

  final double progress;
  final bool isNight;
  final String startTimeLabel;
  final String endTimeLabel;
  final Color accentColor;
  final bool light;

  @override
  State<CelestialPrayerArc> createState() => _CelestialPrayerArcState();
}

class _CelestialPrayerArcState extends State<CelestialPrayerArc>
    with SingleTickerProviderStateMixin {
  AnimationController? _ambientController;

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
      _ambientController ??= AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 3200),
      );
      if (!_ambientController!.isAnimating) {
        _ambientController!.repeat(reverse: true);
      }
    } else {
      _ambientController?.stop();
    }
  }

  @override
  void dispose() {
    _ambientController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final labelColor = widget.light
        ? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.56)
        : Colors.white.withValues(alpha: 0.68);
    final trackColor = widget.light
        ? widget.accentColor.withValues(alpha: 0.20)
        : Colors.white.withValues(alpha: 0.24);
    final horizonColor = widget.light
        ? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08)
        : Colors.white.withValues(alpha: 0.14);

    return RepaintBoundary(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 44,
            width: double.infinity,
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(
                begin: 0.0,
                end: widget.progress.clamp(0.0, 1.0),
              ),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              builder: (_, smoothProgress, __) {
                if (disableAnimations || _ambientController == null) {
                  return CustomPaint(
                    painter: _CelestialArcPainter(
                      progress: smoothProgress,
                      isNight: widget.isNight,
                      isRtl: isRtl,
                      light: widget.light,
                      accentColor: widget.accentColor,
                      trackColor: trackColor,
                      horizonColor: horizonColor,
                      ambientPhase: 0.5,
                    ),
                  );
                }
                return AnimatedBuilder(
                  animation: _ambientController!,
                  builder: (_, __) => CustomPaint(
                    painter: _CelestialArcPainter(
                      progress: smoothProgress,
                      isNight: widget.isNight,
                      isRtl: isRtl,
                      light: widget.light,
                      accentColor: widget.accentColor,
                      trackColor: trackColor,
                      horizonColor: horizonColor,
                      ambientPhase: _ambientController!.value,
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 3),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.startTimeLabel,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: labelColor,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
                Text(
                  widget.endTimeLabel,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: widget.accentColor.withValues(alpha: 0.85),
                    fontFeatures: const [FontFeature.tabularFigures()],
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

class _CelestialArcPainter extends CustomPainter {
  const _CelestialArcPainter({
    required this.progress,
    required this.isNight,
    required this.isRtl,
    required this.light,
    required this.accentColor,
    required this.trackColor,
    required this.horizonColor,
    required this.ambientPhase,
  });

  final double progress;
  final bool isNight;
  final bool isRtl;
  final bool light;
  final Color accentColor;
  final Color trackColor;
  final Color horizonColor;
  final double ambientPhase;

  static const _stars = [
    (x: 0.18, y: 0.24, r: 1.2, phaseOffset: 0.0),
    (x: 0.31, y: 0.44, r: 0.9, phaseOffset: 0.35),
    (x: 0.50, y: 0.14, r: 1.1, phaseOffset: 0.7),
    (x: 0.69, y: 0.42, r: 1.0, phaseOffset: 0.2),
    (x: 0.82, y: 0.22, r: 1.3, phaseOffset: 0.55),
  ];

  Offset _quadBezier(Offset p0, Offset p1, Offset p2, double t) {
    final mt = 1.0 - t;
    return Offset(
      mt * mt * p0.dx + 2 * mt * t * p1.dx + t * t * p2.dx,
      mt * mt * p0.dy + 2 * mt * t * p1.dy + t * t * p2.dy,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    const padX = 14.0;
    final baselineY = size.height - 6.0;
    const leftX = padX;
    final rightX = size.width - padX;
    final startX = isRtl ? rightX : leftX;
    final endX = isRtl ? leftX : rightX;

    final p0 = Offset(startX, baselineY);
    final p2 = Offset(endX, baselineY);
    // Gentle sky dome apex
    final p1 = Offset(size.width / 2, -24.0);

    // Subtle horizon line connecting start and end anchors
    canvas.drawLine(
      Offset(leftX - 4, baselineY),
      Offset(rightX + 4, baselineY),
      Paint()
        ..color = horizonColor
        ..strokeWidth = 1.0
        ..strokeCap = StrokeCap.round,
    );

    // Soft sky dome area tint beneath the arc
    final areaPath = Path()
      ..moveTo(p0.dx, p0.dy)
      ..quadraticBezierTo(p1.dx, p1.dy, p2.dx, p2.dy)
      ..close();
    final domeColor =
        isNight ? const Color(0xFF6366F1) : const Color(0xFFF59E0B);
    canvas.drawPath(
      areaPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            domeColor.withValues(alpha: light ? 0.08 : 0.16),
            domeColor.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, baselineY)),
    );

    // Twinkling stars inside the night sky dome
    if (isNight) {
      for (final s in _stars) {
        final twinkle = 0.25 +
            0.75 *
                (0.5 +
                    0.5 *
                        math.sin(
                          (ambientPhase + s.phaseOffset) * math.pi * 2,
                        ));
        final starColor = light
            ? const Color(0xFF6366F1).withValues(alpha: 0.36 * twinkle)
            : Colors.white.withValues(alpha: 0.65 * twinkle);
        canvas.drawCircle(
          Offset(size.width * s.x, size.height * s.y + 4),
          s.r,
          Paint()..color = starColor,
        );
      }
    }

    // Full remaining dashed arc
    final fullArcPath = Path()
      ..moveTo(p0.dx, p0.dy)
      ..quadraticBezierTo(p1.dx, p1.dy, p2.dx, p2.dy);
    final metrics = fullArcPath.computeMetrics().toList();
    if (metrics.isNotEmpty) {
      final metric = metrics.first;
      final totalLen = metric.length;

      // Dashed remaining portion
      const dashLen = 4.0;
      const gapLen = 4.5;
      var dist = 0.0;
      final dashPaint = Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round;
      while (dist < totalLen) {
        final segEnd = (dist + dashLen).clamp(0.0, totalLen);
        canvas.drawPath(metric.extractPath(dist, segEnd), dashPaint);
        dist += dashLen + gapLen;
      }

      // Elapsed glowing arc
      final elapsedLen = (totalLen * progress).clamp(0.0, totalLen);
      if (elapsedLen > 1.0) {
        final elapsedPath = metric.extractPath(0.0, elapsedLen);
        // Soft ambient glow behind the elapsed arc
        canvas.drawPath(
          elapsedPath,
          Paint()
            ..color = accentColor.withValues(alpha: light ? 0.22 : 0.35)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5.5
            ..strokeCap = StrokeCap.round
            ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
        );
        // Crisp foreground elapsed arc
        canvas.drawPath(
          elapsedPath,
          Paint()
            ..color = accentColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.6
            ..strokeCap = StrokeCap.round,
        );
      }
    }

    // Start & end anchor dots on the horizon
    canvas.drawCircle(p0, 3.0, Paint()..color = accentColor);
    canvas.drawCircle(
      p2,
      3.0,
      Paint()..color = trackColor.withValues(alpha: 0.75),
    );
    canvas.drawCircle(
      p2,
      1.4,
      Paint()..color = light ? Colors.white : const Color(0xFF1E293B),
    );

    // Celestial orb gliding along the exact Bézier curve
    final orbPos = _quadBezier(p0, p1, p2, progress);
    final pulse = 0.78 + 0.22 * Curves.easeInOut.transform(ambientPhase);
    final orbColor =
        isNight ? const Color(0xFF6366F1) : const Color(0xFFF59E0B);

    // Outer breathing halo
    canvas.drawCircle(
      orbPos,
      12.5 * pulse,
      Paint()
        ..color = orbColor.withValues(alpha: light ? 0.16 : 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );

    if (isNight) {
      // Crisp glowing crescent moon
      canvas.drawCircle(
        orbPos,
        7.5,
        Paint()..color = light ? Colors.white : const Color(0xFF1E1B4B),
      );
      canvas.saveLayer(
        Rect.fromCircle(center: orbPos, radius: 10),
        Paint(),
      );
      canvas.drawCircle(
        orbPos,
        6.8,
        Paint()
          ..color = light ? const Color(0xFF5B5FE8) : const Color(0xFFE0E7FF),
      );
      canvas.drawCircle(
        orbPos + const Offset(2.7, -1.8),
        5.6,
        Paint()..blendMode = BlendMode.clear,
      );
      canvas.restore();
    } else {
      // Warm golden sun with delicate rays
      final sunPaint = Paint()
        ..color = light ? const Color(0xFFF59E0B) : const Color(0xFFFCD34D);
      final rayPaint = Paint()
        ..color = sunPaint.color.withValues(alpha: 0.75)
        ..strokeWidth = 1.4
        ..strokeCap = StrokeCap.round;
      for (var i = 0; i < 8; i++) {
        final angle = (i * math.pi / 4) + (ambientPhase * 0.2);
        final inner = Offset(
          orbPos.dx + math.cos(angle) * 6.8,
          orbPos.dy + math.sin(angle) * 6.8,
        );
        final outer = Offset(
          orbPos.dx + math.cos(angle) * 9.3,
          orbPos.dy + math.sin(angle) * 9.3,
        );
        canvas.drawLine(inner, outer, rayPaint);
      }
      canvas.drawCircle(orbPos, 5.2, sunPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CelestialArcPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.isNight != isNight ||
        oldDelegate.isRtl != isRtl ||
        oldDelegate.light != light ||
        oldDelegate.accentColor != accentColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.ambientPhase != ambientPhase;
  }
}
