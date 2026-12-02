import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/// A [ReorderableDelayedDragStartListener] with a snappy 180ms long-press
/// delay (instead of Flutter's default 500ms) so dragging feels immediate
/// without interfering with taps or horizontal swipes.
class FastReorderableDragListener extends ReorderableDelayedDragStartListener {
  const FastReorderableDragListener({
    super.key,
    required super.child,
    required super.index,
    super.enabled,
    this.delay = const Duration(milliseconds: 180),
  });

  final Duration delay;

  @override
  MultiDragGestureRecognizer createRecognizer() {
    return DelayedMultiDragGestureRecognizer(
      delay: delay,
      debugOwner: this,
    );
  }
}
