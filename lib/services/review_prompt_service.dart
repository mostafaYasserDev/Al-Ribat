import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Requests the native Google Play / App Store in-app review prompt gently
/// after a positive milestone, with a generous cooldown so users are never
/// interrupted.
class ReviewPromptService {
  ReviewPromptService._();

  static const String _keyCompletedCount = 'review_completed_count';
  static const String _keyLastPromptMs = 'review_last_prompt_ms';

  static const int minCompletedTasks = 5;
  static const int minStreakDays = 7;
  static const Duration cooldown = Duration(days: 90);

  /// Pure eligibility check used by both runtime logic and unit tests.
  static bool isEligible({
    required int completedCount,
    required int streakDays,
    required int? lastPromptMs,
    required DateTime now,
  }) {
    final hitMilestone =
        completedCount >= minCompletedTasks || streakDays >= minStreakDays;
    if (!hitMilestone) return false;
    if (lastPromptMs == null) return true;
    final elapsed = now.difference(
      DateTime.fromMillisecondsSinceEpoch(lastPromptMs),
    );
    return elapsed >= cooldown;
  }

  /// Increments the positive-completion counter and requests the native review
  /// dialog if eligible on Android or iOS.
  static Future<void> recordPositiveCompletion({int streakDays = 0}) async {
    if (kIsWeb) return;
    final isMobile = defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS;
    if (!isMobile) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final nextCount = (prefs.getInt(_keyCompletedCount) ?? 0) + 1;
      await prefs.setInt(_keyCompletedCount, nextCount);

      final now = DateTime.now();
      final lastPromptMs = prefs.getInt(_keyLastPromptMs);
      if (!isEligible(
        completedCount: nextCount,
        streakDays: streakDays,
        lastPromptMs: lastPromptMs,
        now: now,
      )) {
        return;
      }

      final review = InAppReview.instance;
      if (!await review.isAvailable()) return;

      await prefs.setInt(_keyLastPromptMs, now.millisecondsSinceEpoch);
      await review.requestReview();
    } catch (_) {
      // Review prompts are best-effort and must never break task completion.
    }
  }
}
