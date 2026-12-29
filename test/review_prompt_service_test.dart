import 'package:al_ribat/services/review_prompt_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ReviewPromptService.isEligible', () {
    final now = DateTime(2026, 12, 26, 12);

    test('returns false before reaching any milestone', () {
      expect(
        ReviewPromptService.isEligible(
          completedCount: 2,
          streakDays: 6,
          lastPromptMs: null,
          now: now,
        ),
        isFalse,
      );
    });

    test('returns true at 3 completed tasks when never prompted', () {
      expect(
        ReviewPromptService.isEligible(
          completedCount: 3,
          streakDays: 0,
          lastPromptMs: null,
          now: now,
        ),
        isTrue,
      );
    });

    test('returns true after a completed focus session when never prompted',
        () {
      expect(
        ReviewPromptService.isEligible(
          completedCount: 0,
          streakDays: 0,
          lastPromptMs: null,
          now: now,
          completedFocusSession: true,
        ),
        isTrue,
      );
    });

    test('returns true at 7-day streak when never prompted', () {
      expect(
        ReviewPromptService.isEligible(
          completedCount: 1,
          streakDays: 7,
          lastPromptMs: null,
          now: now,
        ),
        isTrue,
      );
    });

    test('respects 90-day cooldown after last prompt', () {
      final recent = DateTime(2026, 11, 1).millisecondsSinceEpoch;
      expect(
        ReviewPromptService.isEligible(
          completedCount: 25,
          streakDays: 14,
          lastPromptMs: recent,
          now: now,
        ),
        isFalse,
      );

      final old = DateTime(2026, 9, 1).millisecondsSinceEpoch;
      expect(
        ReviewPromptService.isEligible(
          completedCount: 25,
          streakDays: 14,
          lastPromptMs: old,
          now: now,
        ),
        isTrue,
      );
    });
  });
}
