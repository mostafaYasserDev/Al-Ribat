import 'package:flutter/material.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';

/// Displays a countdown/stopwatch string on a guaranteed single line with
/// smooth per-digit rolling transitions (odometer style) and subtle pulsing
/// separators while running.
class AnimatedTimerDigits extends StatefulWidget {
  const AnimatedTimerDigits({
    super.key,
    required this.displayTime,
    required this.style,
    this.isActive = false,
    this.isPaused = false,
    this.countUp = false,
  });

  final String displayTime;
  final TextStyle style;
  final bool isActive;
  final bool isPaused;
  final bool countUp;

  @override
  State<AnimatedTimerDigits> createState() => _AnimatedTimerDigitsState();
}

class _AnimatedTimerDigitsState extends State<AnimatedTimerDigits>
    with SingleTickerProviderStateMixin {
  AnimationController? _colonController;

  bool get _shouldPulseColon => widget.isActive && !widget.isPaused;

  @override
  void initState() {
    super.initState();
    _syncColonController(listenDisabled: false);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncColonController(listenDisabled: true);
  }

  @override
  void didUpdateWidget(covariant AnimatedTimerDigits oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive != widget.isActive ||
        oldWidget.isPaused != widget.isPaused) {
      _syncColonController(listenDisabled: true);
    }
  }

  void _syncColonController({required bool listenDisabled}) {
    final disableAnimations =
        listenDisabled && MediaQuery.disableAnimationsOf(context);
    if (_shouldPulseColon && !disableAnimations) {
      _colonController ??= AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 1000),
      );
      if (!_colonController!.isAnimating) {
        _colonController!.repeat(reverse: true);
      }
    } else {
      _colonController?.stop();
      if (_colonController != null) {
        _colonController!.value = 1.0;
      }
    }
  }

  @override
  void dispose() {
    _colonController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final chars = widget.displayTime.split('');
    final digitStyle = widget.style.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return Semantics(
      label: widget.displayTime,
      excludeSemantics: true,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (var i = 0; i < chars.length; i++)
                chars[i] == ':'
                    ? _buildColon(digitStyle, disableAnimations)
                    : _buildDigitSlot(
                        index: i,
                        char: chars[i],
                        style: digitStyle,
                        disableAnimations: disableAnimations,
                      ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColon(TextStyle style, bool disableAnimations) {
    final text = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1.5),
      child: Text(':', style: style, maxLines: 1, softWrap: false),
    );
    if (disableAnimations || !_shouldPulseColon || _colonController == null) {
      return text;
    }
    return AnimatedBuilder(
      animation: _colonController!,
      builder: (context, child) {
        final opacity = 0.42 +
            (0.58 *
                Curves.easeInOut.transform(
                  _colonController!.value,
                ));
        return Opacity(opacity: opacity, child: child);
      },
      child: text,
    );
  }

  Widget _buildDigitSlot({
    required int index,
    required String char,
    required TextStyle style,
    required bool disableAnimations,
  }) {
    if (disableAnimations) {
      return Text(char, style: style, maxLines: 1, softWrap: false);
    }

    final beginOffset =
        widget.countUp ? const Offset(0, 0.42) : const Offset(0, -0.42);
    final endOffset =
        widget.countUp ? const Offset(0, -0.42) : const Offset(0, 0.42);

    return ClipRect(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: AppDesignTokens.springOut,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          final isIncoming = child.key == ValueKey('$index-$char');
          final slide = Tween<Offset>(
            begin: isIncoming ? beginOffset : endOffset,
            end: Offset.zero,
          ).animate(animation);
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: slide, child: child),
          );
        },
        child: Text(
          char,
          key: ValueKey('$index-$char'),
          style: style,
          maxLines: 1,
          softWrap: false,
        ),
      ),
    );
  }
}
