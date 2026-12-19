import 'package:al_ribat/features/ai_assistant/application/ai_prompt_builder.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_context_snapshot.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_tool_call.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_user_style_profile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const emptySnapshot = AiContextSnapshot();

  group('AiUserStyleProfile', () {
    test('defaults to balanced tone and normal verbosity', () {
      const profile = AiUserStyleProfile();
      expect(profile.tonePreference, AiTonePreference.balanced);
      expect(profile.verbosity, AiVerbosity.normal);
      expect(profile.learnedPreferences, isEmpty);
    });

    test('deduplicates and enforces max 8 learned preferences', () {
      var profile = const AiUserStyleProfile();
      for (var i = 1; i <= 10; i++) {
        profile = profile.addPreference('Note $i');
      }
      expect(
        profile.learnedPreferences.length,
        AiUserStyleProfile.maxLearnedPreferences,
      );
      expect(profile.learnedPreferences.first, 'Note 3');
      expect(profile.learnedPreferences.last, 'Note 10');

      profile = profile.addPreference('note 10');
      expect(
        profile.learnedPreferences.length,
        AiUserStyleProfile.maxLearnedPreferences,
      );
    });

    test('round-trips JSON and handles legacy empty map', () {
      final orig = const AiUserStyleProfile()
          .copyWith(
            tonePreference: AiTonePreference.firm,
            verbosity: AiVerbosity.concise,
          )
          .addPreference('Prefers dawn planning');
      final decoded = AiUserStyleProfile.fromJson(orig.toJson());
      expect(decoded.tonePreference, AiTonePreference.firm);
      expect(decoded.verbosity, AiVerbosity.concise);
      expect(decoded.learnedPreferences, ['Prefers dawn planning']);

      final legacy = AiUserStyleProfile.fromJson(const {});
      expect(legacy.tonePreference, AiTonePreference.balanced);
      expect(legacy.verbosity, AiVerbosity.normal);
    });
  });

  group('AiPromptBuilder', () {
    test('injects language directive for all 6 supported locales', () {
      const expected = {
        'ar': 'Arabic (ar)',
        'en': 'English (en)',
        'id': 'Indonesian (id)',
        'tr': 'Turkish (tr)',
        'fr': 'French (fr)',
        'ur': 'Urdu (ur)',
      };
      for (final entry in expected.entries) {
        final prompt = AiPromptBuilder.build(
          snapshot: emptySnapshot,
          style: const AiUserStyleProfile(),
          localeCode: entry.key,
          isLocal: false,
        );
        expect(prompt.contains(entry.value), isTrue);
        expect(prompt.contains('NEVER impersonate the user'), isTrue);
      }
    });

    test('applies tone preference, learned notes, and keeps local prompt lean',
        () {
      final style = const AiUserStyleProfile()
          .copyWith(tonePreference: AiTonePreference.firm)
          .addPreference('Direct accountability works best');

      final cloud = AiPromptBuilder.build(
        snapshot: emptySnapshot,
        style: style,
        localeCode: 'ar',
        isLocal: false,
      );
      final local = AiPromptBuilder.build(
        snapshot: emptySnapshot,
        style: style,
        localeCode: 'ar',
        isLocal: true,
      );

      expect(cloud.contains('Firm, clear, encouraging'), isTrue);
      expect(cloud.contains('Direct accountability works best'), isTrue);
      expect(local.contains('update_user_style'), isTrue);
      expect(local.length, lessThan(cloud.length));
    });

    test('parses UpdateUserStyleToolCall properly', () {
      final call = AiToolCall.fromJson({
        'action': 'update_user_style',
        'tone': 'firm',
        'verbosity': 'concise',
        'preferenceNote': 'Prefer direct reminders',
      });
      expect(call, isA<UpdateUserStyleToolCall>());
      final s = call as UpdateUserStyleToolCall;
      expect(s.tone, 'firm');
      expect(s.verbosity, 'concise');
      expect(s.preferenceNote, 'Prefer direct reminders');
    });
  });
}
