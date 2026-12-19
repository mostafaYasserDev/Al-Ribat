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

  /// Curated 3-model catalog for local on-device inference (GGUF).
  static List<LocalModelSpec> get catalog {
    final l10n = ActiveL10n.current;
    return [
      LocalModelSpec(
        id: 'qwen-1.5b-q4',
        displayName: 'Qwen 2.5 1.5B (Q4)',
        badge: l10n.aiModelBadgeLight,
        description: l10n.aiModelDescLight,
        sizeMb: 980,
        requiredRamMb: 2200,
        arabicQuality: ArabicQuality.good,
        speedNote: l10n.aiModelSpeedFast,
        fileName: 'qwen2.5-1.5b-instruct-q4_k_m.gguf',
        downloadUrl:
            'https://huggingface.co/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf',
      ),
      LocalModelSpec(
        id: 'gemma3-1b-int4',
        displayName: 'Gemma 3 1B (Q4)',
        badge: l10n.aiModelBadgeBalanced,
        description: l10n.aiModelDescBalanced,
        sizeMb: 530,
        requiredRamMb: 1800,
        arabicQuality: ArabicQuality.good,
        speedNote: l10n.aiModelSpeedFast,
        fileName: 'gemma-3-1b-it-Q4_K_M.gguf',
        downloadUrl:
            'https://huggingface.co/unsloth/gemma-3-1b-it-GGUF/resolve/main/gemma-3-1b-it-Q4_K_M.gguf',
      ),
      LocalModelSpec(
        id: 'llama32-3b-q4',
        displayName: 'Llama 3.2 3B (Q4)',
        badge: l10n.aiModelBadgeSmart,
        description: l10n.aiModelDescSmart,
        sizeMb: 1900,
        requiredRamMb: 3500,
        arabicQuality: ArabicQuality.excellent,
        speedNote: l10n.aiModelSpeedMedium,
        fileName: 'Llama-3.2-3B-Instruct-Q4_K_M.gguf',
        downloadUrl:
            'https://huggingface.co/bartowski/Llama-3.2-3B-Instruct-GGUF/resolve/main/Llama-3.2-3B-Instruct-Q4_K_M.gguf',
      ),
    ];
  }
}
