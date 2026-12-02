enum AiProviderType { groqCloud, localLlm }

class AiProviderConfig {
  const AiProviderConfig({
    this.type = AiProviderType.groqCloud,
    this.groqApiKey,
    this.groqModel = defaultGroqModel,
    this.localModelId,
    this.localModelPath,
    this.hasCompletedOnboarding = false,
    this.proactiveAlertsEnabled = true,
  });

  static const String defaultGroqModel = 'qwen/qwen3.8-27b';
  static const String fastGroqModel = 'openai/gpt-oss-20b';

  final AiProviderType type;
  final String? groqApiKey;
  final String groqModel;
  final String? localModelId;
  final String? localModelPath;
  final bool hasCompletedOnboarding;
  final bool proactiveAlertsEnabled;

  bool get isConfigured => switch (type) {
        AiProviderType.groqCloud =>
          groqApiKey != null && groqApiKey!.trim().isNotEmpty,
        AiProviderType.localLlm =>
          localModelPath != null && localModelPath!.trim().isNotEmpty,
      };

  AiProviderConfig copyWith({
    AiProviderType? type,
    String? groqApiKey,
    bool clearGroqApiKey = false,
    String? groqModel,
    String? localModelId,
    String? localModelPath,
    bool clearLocalModel = false,
    bool? hasCompletedOnboarding,
    bool? proactiveAlertsEnabled,
  }) {
    return AiProviderConfig(
      type: type ?? this.type,
      groqApiKey: clearGroqApiKey ? null : (groqApiKey ?? this.groqApiKey),
      groqModel: groqModel ?? this.groqModel,
      localModelId:
          clearLocalModel ? null : (localModelId ?? this.localModelId),
      localModelPath:
          clearLocalModel ? null : (localModelPath ?? this.localModelPath),
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      proactiveAlertsEnabled:
          proactiveAlertsEnabled ?? this.proactiveAlertsEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'groqApiKey': groqApiKey,
        'groqModel': groqModel,
        'localModelId': localModelId,
        'localModelPath': localModelPath,
        'hasCompletedOnboarding': hasCompletedOnboarding,
        'proactiveAlertsEnabled': proactiveAlertsEnabled,
      };

  factory AiProviderConfig.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String?;
    final type =
        AiProviderType.values.where((e) => e.name == typeName).firstOrNull ??
            AiProviderType.groqCloud;
    final rawModel = json['groqModel'] as String?;
    final resolvedModel = switch (rawModel) {
      null || '' || 'llama-3.3-70b-versatile' => defaultGroqModel,
      'llama-3.1-8b-instant' => fastGroqModel,
      _ => rawModel,
    };
    return AiProviderConfig(
      type: type,
      groqApiKey: json['groqApiKey'] as String?,
      groqModel: resolvedModel,
      localModelId: json['localModelId'] as String?,
      localModelPath: json['localModelPath'] as String?,
      hasCompletedOnboarding: json['hasCompletedOnboarding'] as bool? ?? false,
      proactiveAlertsEnabled: json['proactiveAlertsEnabled'] as bool? ?? true,
    );
  }
}
