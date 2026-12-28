enum ToolActionStatus { pending, executed, dismissed }

sealed class AiToolCall {
  const AiToolCall();

  Map<String, dynamic> toJson();

  static String? _str(Object? v) => v?.toString();
  static String _trimStr(Object? v, [String fallback = '']) =>
      (v?.toString() ?? fallback).trim();

  static AiToolCall? fromJson(Map<String, dynamic> json) {
    final action = _str(json['action']);
    return switch (action) {
      'add_activity' => AddActivityToolCall(
          title: _trimStr(json['title']),
          repetition: _str(json['repetition']) ?? 'daily',
          projectName: _str(json['projectName'])?.trim(),
          linkedPrayer: _str(json['linkedPrayer'])?.trim(),
          type: _str(json['type']) ?? 'independent',
        ),
      'edit_activity' => EditActivityToolCall(
          targetTitle: _trimStr(json['targetTitle']),
          newTitle: _str(json['newTitle'])?.trim(),
          newRepetition: _str(json['newRepetition'])?.trim(),
          newType: _str(json['newType'])?.trim(),
          newLinkedPrayer: _str(json['newLinkedPrayer'])?.trim(),
        ),
      'delete_activity' => DeleteActivityToolCall(
          targetTitle: _trimStr(json['targetTitle']),
        ),
      'create_project' => CreateProjectToolCall(
          name: _trimStr(json['name']),
          description: _str(json['description'])?.trim(),
          tasks: (json['tasks'] is List)
              ? (json['tasks'] as List<dynamic>)
                  .map((e) => e.toString().trim())
                  .where((e) => e.isNotEmpty)
                  .toList()
              : const [],
        ),
      'complete_activity' => CompleteActivityToolCall(
          targetTitle: _trimStr(json['targetTitle']),
        ),
      'start_focus_session' => StartFocusSessionToolCall(
          title: _trimStr(json['title']),
          durationMinutes: (json['durationMinutes'] is num)
              ? (json['durationMinutes'] as num).toInt().clamp(1, 240)
              : 25,
        ),
      'add_reflection' => AddReflectionToolCall(
          text: _trimStr(json['text']),
          title: _str(json['title'])?.trim(),
          mood: _str(json['mood'])?.trim(),
        ),
      'toggle_project_home_visibility' => ToggleProjectHomeVisibilityToolCall(
          projectName: _trimStr(json['projectName']),
          visible: json['visible'] is bool ? json['visible'] as bool : true,
        ),
      'update_theme_mode' => UpdateThemeModeToolCall(
          mode: switch (_trimStr(json['mode']).toLowerCase()) {
            'dark' => 'dark',
            'light' => 'light',
            _ => 'system',
          },
        ),
      'update_user_style' => UpdateUserStyleToolCall(
          tone: _str(json['tone'])?.trim().toLowerCase(),
          verbosity: _str(json['verbosity'])?.trim().toLowerCase(),
          preferenceNote: _str(json['preferenceNote'])?.trim(),
        ),
      _ => null,
    };
  }
}

class AddActivityToolCall extends AiToolCall {
  const AddActivityToolCall({
    required this.title,
    this.repetition = 'daily',
    this.projectName,
    this.linkedPrayer,
    this.type = 'independent',
  });

  final String title;
  final String repetition;
  final String? projectName;
  final String? linkedPrayer;
  final String type;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'add_activity',
        'title': title,
        'repetition': repetition,
        'projectName': projectName,
        'linkedPrayer': linkedPrayer,
        'type': type,
      };
}

class EditActivityToolCall extends AiToolCall {
  const EditActivityToolCall({
    required this.targetTitle,
    this.newTitle,
    this.newRepetition,
    this.newType,
    this.newLinkedPrayer,
  });

  final String targetTitle;
  final String? newTitle;
  final String? newRepetition;
  final String? newType;
  final String? newLinkedPrayer;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'edit_activity',
        'targetTitle': targetTitle,
        'newTitle': newTitle,
        'newRepetition': newRepetition,
        'newType': newType,
        'newLinkedPrayer': newLinkedPrayer,
      };
}

class DeleteActivityToolCall extends AiToolCall {
  const DeleteActivityToolCall({required this.targetTitle});

  final String targetTitle;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'delete_activity',
        'targetTitle': targetTitle,
      };
}

class CreateProjectToolCall extends AiToolCall {
  const CreateProjectToolCall({
    required this.name,
    this.description,
    this.tasks = const [],
  });

  final String name;
  final String? description;
  final List<String> tasks;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'create_project',
        'name': name,
        'description': description,
        'tasks': tasks,
      };
}

class CompleteActivityToolCall extends AiToolCall {
  const CompleteActivityToolCall({required this.targetTitle});

  final String targetTitle;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'complete_activity',
        'targetTitle': targetTitle,
      };
}

class StartFocusSessionToolCall extends AiToolCall {
  const StartFocusSessionToolCall({
    required this.title,
    this.durationMinutes = 25,
  });

  final String title;
  final int durationMinutes;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'start_focus_session',
        'title': title,
        'durationMinutes': durationMinutes,
      };
}

class AddReflectionToolCall extends AiToolCall {
  const AddReflectionToolCall({
    required this.text,
    this.title,
    this.mood,
  });

  final String text;
  final String? title;
  final String? mood;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'add_reflection',
        'text': text,
        'title': title,
        'mood': mood,
      };
}

class ToggleProjectHomeVisibilityToolCall extends AiToolCall {
  const ToggleProjectHomeVisibilityToolCall({
    required this.projectName,
    required this.visible,
  });

  final String projectName;
  final bool visible;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'toggle_project_home_visibility',
        'projectName': projectName,
        'visible': visible,
      };
}

class UpdateThemeModeToolCall extends AiToolCall {
  const UpdateThemeModeToolCall({required this.mode});

  /// One of `'light'`, `'dark'`, or `'system'`.
  final String mode;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'update_theme_mode',
        'mode': mode,
      };
}

class UpdateUserStyleToolCall extends AiToolCall {
  const UpdateUserStyleToolCall({
    this.tone,
    this.verbosity,
    this.preferenceNote,
  });

  final String? tone;
  final String? verbosity;
  final String? preferenceNote;

  @override
  Map<String, dynamic> toJson() => {
        'action': 'update_user_style',
        if (tone != null) 'tone': tone,
        if (verbosity != null) 'verbosity': verbosity,
        if (preferenceNote != null) 'preferenceNote': preferenceNote,
      };
}

class ProposedToolAction {
  const ProposedToolAction({
    required this.id,
    required this.call,
    this.status = ToolActionStatus.pending,
  });

  final String id;
  final AiToolCall call;
  final ToolActionStatus status;

  ProposedToolAction copyWith({ToolActionStatus? status}) {
    return ProposedToolAction(
      id: id,
      call: call,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'call': call.toJson(),
        'status': status.name,
      };

  static ProposedToolAction? fromJson(Map<String, dynamic> json) {
    final callMap = json['call'];
    if (callMap is! Map<String, dynamic>) return null;
    final call = AiToolCall.fromJson(callMap);
    if (call == null) return null;
    final statusName = json['status']?.toString();
    final status = ToolActionStatus.values
            .where((e) => e.name == statusName)
            .firstOrNull ??
        ToolActionStatus.pending;
    return ProposedToolAction(
      id: json['id']?.toString() ?? 'act_0',
      call: call,
      status: status,
    );
  }
}
