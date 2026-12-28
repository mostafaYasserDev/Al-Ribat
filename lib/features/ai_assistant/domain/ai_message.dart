import 'ai_tool_call.dart';

enum AiRole { user, assistant, system }

class AiMessage {
  const AiMessage({
    required this.id,
    required this.role,
    required this.content,
    required this.createdAt,
    this.isError = false,
    this.proposedActions = const [],
  });

  final String id;
  final AiRole role;
  final String content;
  final DateTime createdAt;
  final bool isError;
  final List<ProposedToolAction> proposedActions;

  AiMessage copyWith({
    String? content,
    bool? isError,
    List<ProposedToolAction>? proposedActions,
  }) {
    return AiMessage(
      id: id,
      role: role,
      content: content ?? this.content,
      createdAt: createdAt,
      isError: isError ?? this.isError,
      proposedActions: proposedActions ?? this.proposedActions,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'role': role.name,
        'content': content,
        'createdAt': createdAt.toIso8601String(),
        'isError': isError,
        'proposedActions': proposedActions.map((a) => a.toJson()).toList(),
      };

  factory AiMessage.fromJson(Map<String, dynamic> json) {
    final roleName = json['role']?.toString();
    final role = AiRole.values.where((e) => e.name == roleName).firstOrNull ??
        AiRole.assistant;
    final rawActions = json['proposedActions'];
    final actions = rawActions is List
        ? rawActions
            .whereType<Map<String, dynamic>>()
            .map(ProposedToolAction.fromJson)
            .whereType<ProposedToolAction>()
            .toList()
        : const <ProposedToolAction>[];

    final rawId = json['id']?.toString();
    return AiMessage(
      id: (rawId != null && rawId.isNotEmpty)
          ? rawId
          : 'msg_${DateTime.now().microsecondsSinceEpoch}',
      role: role,
      content: json['content']?.toString() ?? '',
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
          DateTime.now(),
      isError: json['isError'] is bool ? json['isError'] as bool : false,
      proposedActions: actions,
    );
  }
}
