import 'package:al_ribat/features/ai_assistant/data/groq_client.dart';
import 'package:al_ribat/features/ai_assistant/data/local_llm_client.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_provider_config.dart';
import 'package:al_ribat/features/brain_dump/data/smart_triage_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('analyzeSmart throws notConfigured when no AI provider is ready',
      () async {
    await expectLater(
      () => SmartTriageService.analyzeSmart(
        rawText: 'اقرأ صفحة من القرآن وأكلم أحمد',
        config: const AiProviderConfig(type: AiProviderType.groqCloud),
        groqClient: GroqClient(),
        localClient: LocalLlmClient(),
      ),
      throwsA(
        isA<SmartTriageException>().having(
          (e) => e.code,
          'code',
          SmartTriageErrorCode.notConfigured,
        ),
      ),
    );

    await expectLater(
      () => SmartTriageService.analyzeSmart(
        rawText: 'مهمة تجريبية',
        config: const AiProviderConfig(type: AiProviderType.localLlm),
        groqClient: GroqClient(),
        localClient: LocalLlmClient(),
      ),
      throwsA(
        isA<SmartTriageException>().having(
          (e) => e.code,
          'code',
          SmartTriageErrorCode.notConfigured,
        ),
      ),
    );
  });
}
