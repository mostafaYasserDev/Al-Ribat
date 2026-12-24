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

  /// Single strong local model catalog (GGUF).
  /// Smaller models (<4B) were removed to guarantee high Arabic quality.
  static List<LocalModelSpec> get catalog {
    final l10n = ActiveL10n.current;
    return [
      LocalModelSpec(
        id: 'qwen3-4b-2507-q5',
        displayName: 'Qwen 3 4B Instruct (Q5)',
        badge: l10n.aiModelBadgeSmart,
        description: l10n.aiModelDescSmart,
        sizeMb: 2756,
        requiredRamMb: 4500,
        arabicQuality: ArabicQuality.excellent,
        speedNote: l10n.aiModelSpeedMedium,
        fileName: 'Qwen3-4B-Instruct-2507-Q5_K_M.gguf',
        downloadUrl:
            'https://huggingface.co/unsloth/Qwen3-4B-Instruct-2507-GGUF/resolve/main/Qwen3-4B-Instruct-2507-Q5_K_M.gguf',
      ),
    ];
  }
}
