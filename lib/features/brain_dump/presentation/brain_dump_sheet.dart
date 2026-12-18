import 'package:flutter/material.dart';

import 'brain_dump_screen.dart';

/// Backward-compatible entry point delegating to the full-screen [BrainDumpScreen]
/// with Apple spatial morph transition.
class BrainDumpSheet {
  static Future<void> open(
    BuildContext context, {
    int initialTab = 0,
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 18,
  }) {
    return BrainDumpScreen.open(
      context,
      initialTab: initialTab,
      sourceContext: sourceContext,
      sourceColor: sourceColor,
      sourceRadius: sourceRadius,
    );
  }
}
