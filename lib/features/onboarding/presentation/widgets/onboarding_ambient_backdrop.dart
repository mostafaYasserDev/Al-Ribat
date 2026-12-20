import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Smoothly interpolates dual atmospheric radial gradients across the 5
/// onboarding scenes as the user swipes through [pageOffset].
class OnboardingAmbientBackdrop extends StatelessWidget {
  const OnboardingAmbientBackdrop({
    super.key,
    required this.pageOffset,
    required this.isDark,
  });

  final double pageOffset;
  final bool isDark;

  static const _primaryAccents = [
    Color(0xFF1F6F4A), // 1. Dawn emerald
    Color(0xFF0A84FF), // 2. Sky daylight
    Color(0xFF5856D6), // 3. Focus indigo
    Color(0xFF7C3AED), // 4. Reflection violet
    Color(0xFF10B981), // 5. Vibrant emerald start
  ];

  static const _secondaryAccents = [
    Color(0xFF10B981),
    Color(0xFF5AC8FA),
    Color(0xFF007AFF),
    Color(0xFFEC4899),
    Color(0xFF0EA5E9),
  ];

  Color _sample(List<Color> colors, double page) {
    final clamped = page.clamp(0.0, (colors.length - 1).toDouble());
    final i = clamped.floor();
    final next = (i + 1).clamp(0, colors.length - 1);
    final t = clamped - i;
    return Color.lerp(colors[i], colors[next], t)!;
  }

  @override
  Widget build(BuildContext context) {
    final c1 = _sample(_primaryAccents, pageOffset);
    final c2 = _sample(_secondaryAccents, pageOffset);
    final shift = lerpDouble(-0.75, 0.75, (pageOffset / 4.0).clamp(0.0, 1.0))!;
    final a1 = isDark ? 0.24 : 0.14;
    final a2 = isDark ? 0.14 : 0.08;

    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(shift * -0.8, -0.68),
                radius: 1.08,
                colors: [
                  c1.withValues(alpha: a1),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(shift * 0.9, 0.65),
                radius: 0.95,
                colors: [
                  c2.withValues(alpha: a2),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
