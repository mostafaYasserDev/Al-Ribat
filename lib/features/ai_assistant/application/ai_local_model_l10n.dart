import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_local_model_spec.dart';

extension LocalModelSpecL10n on LocalModelSpec {
  String get arabicQualityLabel => switch (arabicQuality) {
        ArabicQuality.acceptable => ActiveL10n.current.aiQualityAcceptable,
        ArabicQuality.good => ActiveL10n.current.aiQualityGood,
        ArabicQuality.excellent => ActiveL10n.current.aiQualityExcellent,
      };

  String get localizedBadge =>
      id == 'qwen3-4b-2507-q5' ? ActiveL10n.current.aiModelBadgeSmart : badge;

  String get localizedDescription => id == 'qwen3-4b-2507-q5'
      ? ActiveL10n.current.aiModelDescSmart
      : description;

  String get localizedSpeedNote => id == 'qwen3-4b-2507-q5'
      ? ActiveL10n.current.aiModelSpeedMedium
      : speedNote;
}
