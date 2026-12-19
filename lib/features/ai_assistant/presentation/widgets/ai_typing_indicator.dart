import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Smoothly bouncing three-dot typing indicator used while RibatAI generates.
class AiTypingIndicator extends StatefulWidget {
  const AiTypingIndicator({super.key, required this.accent});

  final Color accent;

  @override
  State<AiTypingIndicator> createState() => _AiTypingIndicatorState();
}

class _AiTypingIndicatorState extends State<AiTypingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final phase = (_controller.value * 2 * math.pi) - (i * 0.85);
            final wave = (math.sin(phase) + 1) / 2;
            final scale = 0.72 + (wave * 0.42);
            final dy = -wave * 4.0;
            return Transform.translate(
              offset: Offset(0, dy),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  width: 8,
                  height: 8,
                  margin: EdgeInsetsDirectional.only(end: i < 2 ? 6 : 0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.accent.withValues(alpha: 0.45 + wave * 0.55),
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

/// Gentle entrance animation (fade + slide up + soft scale) for new messages.
class AiMessageEntrance extends StatelessWidget {
  const AiMessageEntrance({
    super.key,
    required this.child,
    this.fromUser = false,
  });

  final Widget child;
  final bool fromUser;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      builder: (context, t, inner) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(fromUser ? (1 - t) * 10 : -(1 - t) * 10, (1 - t) * 14),
          child: Transform.scale(
            scale: 0.96 + (0.04 * t),
            alignment: fromUser
                ? AlignmentDirectional.centerEnd
                : AlignmentDirectional.centerStart,
            child: inner,
          ),
        ),
      ),
      child: child,
    );
  }
}
