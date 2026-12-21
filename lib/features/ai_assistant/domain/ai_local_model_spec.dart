import 'package:al_ribat/core/l10n/active_l10n.dart';

enum ArabicQuality { acceptable, good, excellent }

class LocalModelSpec {
  const LocalModelSpec({
    required this.id,
    required this.displayName,
    required this.badge,
    required this.description,
    required this.sizeMb,
    required this.requiredRamMb,
    required this.arabicQuality,
    required this.speedNote,
    required this.fileName,
    required this.downloadUrl,
  });

  final String id;
  final String displayName;
  final String badge;
  final String description;
  final int sizeMb;
  final int requiredRamMb;
  final ArabicQuality arabicQuality;
  final String speedNote;
  final String fileName;
  final String downloadUrl;

  String get arabicQualityLabel => switch (arabicQuality) {
        ArabicQuality.acceptable => ActiveL10n.current.aiQualityAcceptable,
        ArabicQuality.good => ActiveL10n.current.aiQualityGood,
        ArabicQuality.excellent => ActiveL10n.current.aiQualityExcellent,
      };

  /// Curated 3-model catalog (ascending size) for on-device GGUF inference.
  /// Minimum quality floor is 1.7B to ensure coherent, natural Arabic replies.
  static List<LocalModelSpec> get catalog {
    final l10n = ActiveL10n.current;
    return [
      LocalModelSpec(
        id: 'qwen3-1.7b-q4',
        displayName: 'Qwen 3 1.7B (Q4)',
        badge: l10n.aiModelBadgeLight,
        description: l10n.aiModelDescLight,
        sizeMb: 1056,
        requiredRamMb: 2300,
        arabicQuality: ArabicQuality.good,
        speedNote: l10n.aiModelSpeedFast,
        fileName: 'Qwen3-1.7B-Q4_K_M.gguf',
        downloadUrl:
            'https://huggingface.co/unsloth/Qwen3-1.7B-GGUF/resolve/main/Qwen3-1.7B-Q4_K_M.gguf',
      ),
      LocalModelSpec(
        id: 'qwen25-3b-q4',
        displayName: 'Qwen 2.5 3B (Q4)',
        badge: l10n.aiModelBadgeBalanced,
        description: l10n.aiModelDescBalanced,
        sizeMb: 2007,
        requiredRamMb: 3400,
        arabicQuality: ArabicQuality.excellent,
        speedNote: l10n.aiModelSpeedMedium,
        fileName: 'qwen2.5-3b-instruct-q4_k_m.gguf',
        downloadUrl:
            'https://huggingface.co/Qwen/Qwen2.5-3B-Instruct-GGUF/resolve/main/qwen2.5-3b-instruct-q4_k_m.gguf',
      ),
      LocalModelSpec(
        id: 'qwen3-4b-2507-q4',
        displayName: 'Qwen 3 4B Instruct (Q4)',
        badge: l10n.aiModelBadgeSmart,
        description: l10n.aiModelDescSmart,
        sizeMb: 2381,
        requiredRamMb: 4000,
        arabicQuality: ArabicQuality.excellent,
        speedNote: l10n.aiModelSpeedMedium,
        fileName: 'Qwen3-4B-Instruct-2507-Q4_K_M.gguf',
        downloadUrl:
            'https://huggingface.co/unsloth/Qwen3-4B-Instruct-2507-GGUF/resolve/main/Qwen3-4B-Instruct-2507-Q4_K_M.gguf',
      ),
    ];
  }
}
