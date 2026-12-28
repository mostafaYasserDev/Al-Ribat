import 'package:flutter_test/flutter_test.dart';

import 'package:al_ribat/features/ai_assistant/domain/ai_message.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_tool_call.dart';

void main() {
  group('AI JSON resilience (#86)', () {
    test('AiMessage.fromJson survives non-string fields and bad lists', () {
      final msg = AiMessage.fromJson({
        'id': 12345,
        'role': 99,
        'content': {'unexpected': true},
        'createdAt': 42,
        'isError': 'yes',
        'proposedActions': 'not-a-list',
      });
      expect(msg.id, '12345');
      expect(msg.role, AiRole.assistant);
      expect(msg.isError, isFalse);
      expect(msg.proposedActions, isEmpty);
    });

    test('AiToolCall.fromJson survives non-string and double fields', () {
      final call = AiToolCall.fromJson({
        'action': 'start_focus_session',
        'title': 77,
        'durationMinutes': 30.5,
      });
      expect(call, isA<StartFocusSessionToolCall>());
      final focus = call! as StartFocusSessionToolCall;
      expect(focus.title, '77');
      expect(focus.durationMinutes, 30);

      final createProj = AiToolCall.fromJson({
        'action': 'create_project',
        'name': 'My Project',
        'tasks': 'not-a-list',
      });
      expect(createProj, isA<CreateProjectToolCall>());
      expect((createProj! as CreateProjectToolCall).tasks, isEmpty);
    });

    test('ProposedToolAction.fromJson survives non-string id and status', () {
      final action = ProposedToolAction.fromJson({
        'id': 1,
        'status': 2,
        'call': {'action': 'delete_activity', 'targetTitle': 404},
      });
      expect(action, isNotNull);
      expect(action!.id, '1');
      expect(action.status, ToolActionStatus.pending);
      expect(
        (action.call as DeleteActivityToolCall).targetTitle,
        '404',
      );
    });
  });
}
