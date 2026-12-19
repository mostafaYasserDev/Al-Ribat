import 'package:flutter/material.dart';

/// Apple-inspired row of rounded hour capsules representing the elapsed,
/// active, and upcoming hours within the current prayer-to-prayer window.
class HourlyRibatCapsules extends StatefulWidget {
  const HourlyRibatCapsules({
    super.key,
    required this.totalDuration,
    required this.progress,
    required this.accentColor,
    required this.light,
  });

  final Duration totalDuration;
  final double progress;
  final Color accentColor;
  final bool light;

  @override
  State<HourlyRibatCapsules> createState() => _HourlyRibatCapsulesState();
}

class _HourlyRibatCapsulesState extends State<HourlyRibatCapsules>
    with SingleTickerProviderStateMixin {
  AnimationController? _pulseController;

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
      _pulseController ??= AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 2400),
      );
      if (!_pulseController!.isAnimating) {
        _pulseController!.repeat(reverse: true);
      }
    } else {
      _pulseController?.stop();
    }
  }

  @override
  void dispose() {
    _pulseController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = MediaQuery.disableAnimationsOf(context);
    final totalMinutes = widget.totalDuration.inMinutes.clamp(30, 1440);
    final count = (totalMinutes / 60).ceil().clamp(2, 12);
    final trackColor = widget.light
        ? Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.085)
        : Colors.white.withValues(alpha: 0.14);

    return RepaintBoundary(
      child: SizedBox(
        height: 18,
        width: double.infinity,
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(
            begin: 0.0,
            end: widget.progress.clamp(0.0, 1.0),
          ),
          duration: const Duration(milliseconds: 680),
          curve: Curves.easeOutCubic,
          builder: (_, smoothProgress, __) {
            final exact = smoothProgress * count;
            final activeIdx = smoothProgress >= 1.0
                ? count
                : exact.floor().clamp(0, count - 1);

            Widget buildRow(double pulseValue) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  for (var i = 0; i < count; i++) ...[
                    if (i > 0) const SizedBox(width: 4.5),
                    Expanded(
                      child: _HourCapsule(
                        isCompleted: i < activeIdx,
                        isCurrent: i == activeIdx && smoothProgress < 1.0,
                        fillFraction: i < activeIdx
                            ? 1.0
                            : (i == activeIdx
                                ? (exact - i).clamp(0.08, 1.0)
                                : 0.0),
                        accentColor: widget.accentColor,
                        trackColor: trackColor,
                        light: widget.light,
                        pulseValue: pulseValue,
                      ),
                    ),
                  ],
                ],
              );
            }

            if (disabled || _pulseController == null) {
              return buildRow(0.5);
            }

            return AnimatedBuilder(
              animation: _pulseController!,
              builder: (_, __) => buildRow(
                Curves.easeInOut.transform(_pulseController!.value),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HourCapsule extends StatelessWidget {
  const _HourCapsule({
    required this.isCompleted,
    required this.isCurrent,
    required this.fillFraction,
    required this.accentColor,
    required this.trackColor,
    required this.light,
    required this.pulseValue,
  });

  final bool isCompleted;
  final bool isCurrent;
  final double fillFraction;
  final Color accentColor;
  final Color trackColor;
  final bool light;
  final double pulseValue;

  @override
  Widget build(BuildContext context) {
    final height = isCurrent ? 13.0 : 8.5;
    final radius = BorderRadius.circular(height / 2);

    if (isCompleted) {
      return Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(accentColor, Colors.white, light ? 0.14 : 0.18)!,
              accentColor.withValues(alpha: light ? 0.78 : 0.85),
            ],
          ),
        ),
      );
    }

    if (!isCurrent) {
      return Container(
        height: height,
        decoration: BoxDecoration(
          color: trackColor,
          borderRadius: radius,
        ),
      );
    }

    // Active hour capsule with soft breathing aura and partial liquid fill.
    final haloAlpha = (light ? 0.16 : 0.28) + (0.14 * pulseValue);
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: light ? 0.13 : 0.20),
        borderRadius: radius,
        border: Border.all(
          color: accentColor.withValues(alpha: 0.22 + (0.16 * pulseValue)),
          width: 0.7,
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: haloAlpha),
            blurRadius: 6 + (pulseValue * 5),
            spreadRadius: 0.2,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: fillFraction,
          heightFactor: 1.0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerStart,
                end: AlignmentDirectional.centerEnd,
                colors: [
                  accentColor.withValues(alpha: 0.82),
                  Color.lerp(accentColor, Colors.white, 0.22)!
                      .withValues(alpha: 0.86 + (0.14 * pulseValue)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
