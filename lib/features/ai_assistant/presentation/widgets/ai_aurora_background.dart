import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Permanent, silky-smooth GPU-friendly Aurora ambient background for RibatAI.
///
/// Shifts palette based on the active engine ([isLocal]):
/// - Cloud (Groq): sky blue, indigo, soft violet nebula.
/// - Local (GGUF): emerald, teal, soft warm gold oasis glow.
class AiAuroraBackground extends StatefulWidget {
  const AiAuroraBackground({
    super.key,
    required this.isLocal,
    required this.isStreaming,
    required this.child,
  });

  final bool isLocal;
  final bool isStreaming;
  final Widget child;

  @override
  State<AiAuroraBackground> createState() => _AiAuroraBackgroundState();
}

class _AiAuroraBackgroundState extends State<AiAuroraBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _animationsDisabled = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disabled = MediaQuery.disableAnimationsOf(context);
    if (disabled != _animationsDisabled) {
      _animationsDisabled = disabled;
      if (disabled) {
        _controller.stop();
        _controller.value = 0.25;
      } else if (!_controller.isAnimating) {
        _controller.repeat();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final baseAlpha = isDark
        ? (widget.isStreaming ? 0.28 : 0.19)
        : (widget.isStreaming ? 0.22 : 0.13);

    final (c1, c2, c3) = widget.isLocal
        ? (
            const Color(0xFF00A86B),
            const Color(0xFF0EA5A4),
            const Color(0xFFD4AF37),
          )
        : (
            const Color(0xFF5856D6),
            const Color(0xFF007AFF),
            const Color(0xFFA855F7),
          );

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: theme.scaffoldBackgroundColor),
        RepaintBoundary(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final angle = _controller.value * 2 * math.pi;
              return CustomPaint(
                painter: _AuroraPainter(
                  angle: angle,
                  color1: c1.withValues(alpha: baseAlpha),
                  color2: c2.withValues(alpha: baseAlpha * 0.9),
                  color3: c3.withValues(alpha: baseAlpha * 0.72),
                ),
              );
            },
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _AuroraPainter extends CustomPainter {
  const _AuroraPainter({
    required this.angle,
    required this.color1,
    required this.color2,
    required this.color3,
  });

  final double angle;
  final Color color1;
  final Color color2;
  final Color color3;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final radius = math.max(w, h) * 0.62;

    void drawOrb(Offset center, Color color, double r) {
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [color, color.withValues(alpha: 0.0)],
          stops: const [0.0, 1.0],
        ).createShader(Rect.fromCircle(center: center, radius: r));
      canvas.drawCircle(center, r, paint);
    }

    drawOrb(
      Offset(
        w * (0.25 + 0.22 * math.sin(angle)),
        h * (0.18 + 0.10 * math.cos(angle)),
      ),
      color1,
      radius,
    );
    drawOrb(
      Offset(
        w * (0.78 + 0.16 * math.cos(angle * 0.8 + 1.2)),
        h * (0.48 + 0.18 * math.sin(angle * 0.8 + 0.7)),
      ),
      color2,
      radius * 0.92,
    );
    drawOrb(
      Offset(
        w * (0.42 + 0.24 * math.sin(angle * 1.1 + 2.4)),
        h * (0.86 + 0.08 * math.cos(angle * 1.1 + 1.9)),
      ),
      color3,
      radius * 0.88,
    );
  }

  @override
  bool shouldRepaint(covariant _AuroraPainter oldDelegate) =>
      oldDelegate.angle != angle ||
      oldDelegate.color1 != color1 ||
      oldDelegate.color2 != color2 ||
      oldDelegate.color3 != color3;
}
