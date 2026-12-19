import 'dart:convert';

import '../domain/ai_tool_call.dart';

class ParsedAiResponse {
  const ParsedAiResponse({
    required this.cleanText,
    required this.actions,
  });

  final String cleanText;
  final List<ProposedToolAction> actions;
}

class AiToolParser {
  const AiToolParser();

  static final RegExp _actionBlockRegex = RegExp(
    r'```\s*ribat_action\b\s*([\s\S]*?)```',
    multiLine: true,
    caseSensitive: false,
  );

  static final RegExp _thinkBlockRegex = RegExp(
    r'<think>[\s\S]*?(?:</think>|$)',
    multiLine: true,
    caseSensitive: false,
  );

  ParsedAiResponse parse(String rawResponse, {required String messageId}) {
    final actions = <ProposedToolAction>[];
    var idx = 0;

    final withoutThink = rawResponse.replaceAll(_thinkBlockRegex, '');
    final clean = withoutThink.replaceAllMapped(_actionBlockRegex, (match) {
      final jsonStr = (match.group(1) ?? '').trim();
      try {
        final decoded = jsonDecode(jsonStr);
        final items = decoded is List
            ? decoded.whereType<Map<String, dynamic>>()
            : (decoded is Map<String, dynamic>
                ? <Map<String, dynamic>>[decoded]
                : const <Map<String, dynamic>>[]);
        for (final map in items) {
          final call = AiToolCall.fromJson(map);
          if (call != null && _isValidCall(call)) {
            actions.add(
              ProposedToolAction(
                id: '${messageId}_act_$idx',
                call: call,
              ),
            );
            idx++;
          }
        }
      } catch (_) {
        // Ignore malformed JSON action blocks safely.
      }
      return '';
    }).trim();

    return ParsedAiResponse(
      cleanText: clean,
      actions: actions,
    );
  }

  bool _isValidCall(AiToolCall call) => switch (call) {
        AddActivityToolCall(:final title) => title.isNotEmpty,
        EditActivityToolCall(:final targetTitle) => targetTitle.isNotEmpty,
        DeleteActivityToolCall(:final targetTitle) => targetTitle.isNotEmpty,
        CreateProjectToolCall(:final name) => name.isNotEmpty,
        CompleteActivityToolCall(:final targetTitle) => targetTitle.isNotEmpty,
        StartFocusSessionToolCall(:final durationMinutes) =>
          durationMinutes >= 1 && durationMinutes <= 240,
        AddReflectionToolCall(:final text) => text.isNotEmpty,
        ToggleProjectHomeVisibilityToolCall(:final projectName) =>
          projectName.isNotEmpty,
        UpdateThemeModeToolCall(:final mode) =>
          mode == 'light' || mode == 'dark' || mode == 'system',
        UpdateUserStyleToolCall(
          :final tone,
          :final verbosity,
          :final preferenceNote,
        ) =>
          (tone != null && tone.isNotEmpty) ||
              (verbosity != null && verbosity.isNotEmpty) ||
              (preferenceNote != null && preferenceNote.isNotEmpty),
      };
}
