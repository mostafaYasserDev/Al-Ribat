import 'package:hive_flutter/hive_flutter.dart';

/// Persistence helper for first-run onboarding state.
abstract final class OnboardingStorage {
  static const String seenKey = 'has_seen_onboarding_v1';

  /// Returns `true` if onboarding should be shown on this launch.
  /// Existing users with saved data automatically bypass first-run intro.
  static bool shouldShow() {
    if (!Hive.isBoxOpen('meta_box')) return false;
    final meta = Hive.box<String>('meta_box');
    if (meta.get(seenKey) == 'true') return false;
    final hasActivities = Hive.isBoxOpen('activities_box') &&
        Hive.box<String>('activities_box').isNotEmpty;
    final hasSettings = meta.containsKey('settings');
    if (hasActivities || hasSettings) {
      meta.put(seenKey, 'true');
      return false;
    }
    return true;
  }

  static Future<void> markSeen() async {
    if (!Hive.isBoxOpen('meta_box')) return;
    await Hive.box<String>('meta_box').put(seenKey, 'true');
  }
}
