import 'package:al_ribat/features/ai_assistant/domain/ai_tool_call.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('New full-app AI tool calls parsing & serialization', () {
    test('parses complete_activity', () {
      final call = AiToolCall.fromJson({
        'action': 'complete_activity',
        'targetTitle': 'أذكار الصباح',
      });
      expect(call, isA<CompleteActivityToolCall>());
      expect((call as CompleteActivityToolCall).targetTitle, 'أذكار الصباح');
      expect(call.toJson()['action'], 'complete_activity');
    });

    test('parses start_focus_session and clamps duration safely', () {
      final call = AiToolCall.fromJson({
        'action': 'start_focus_session',
        'title': 'مراجعة القرآن',
        'durationMinutes': 999,
      });
      expect(call, isA<StartFocusSessionToolCall>());
      expect((call as StartFocusSessionToolCall).durationMinutes, 240);
    });

    test('parses add_reflection', () {
      final call = AiToolCall.fromJson({
        'action': 'add_reflection',
        'title': 'خاطرة المساء',
        'text': 'يوم مثمر والحمد لله',
        'mood': 'ممتن',
      });
      expect(call, isA<AddReflectionToolCall>());
      final r = call as AddReflectionToolCall;
      expect(r.title, 'خاطرة المساء');
      expect(r.mood, 'ممتن');
    });

    test('parses toggle_project_home_visibility', () {
      final call = AiToolCall.fromJson({
        'action': 'toggle_project_home_visibility',
        'projectName': 'ختمة القرآن',
        'visible': false,
      });
      expect(call, isA<ToggleProjectHomeVisibilityToolCall>());
      final t = call as ToggleProjectHomeVisibilityToolCall;
      expect(t.projectName, 'ختمة القرآن');
      expect(t.visible, isFalse);
    });

    test('parses update_theme_mode with safe fallback to system', () {
      final dark = AiToolCall.fromJson({
        'action': 'update_theme_mode',
        'mode': 'dark',
      });
      expect((dark as UpdateThemeModeToolCall).mode, 'dark');

      final invalid = AiToolCall.fromJson({
        'action': 'update_theme_mode',
        'mode': 'neon_pink',
      });
      expect((invalid as UpdateThemeModeToolCall).mode, 'system');
    });
  });
}
