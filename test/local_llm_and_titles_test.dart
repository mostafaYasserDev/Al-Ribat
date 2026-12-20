import 'package:al_ribat/features/ai_assistant/application/ai_providers.dart';
import 'package:al_ribat/features/ai_assistant/data/local_llm_client.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_local_model_spec.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog is ascending by size with unique ids and GGUF urls', () {
    final c = LocalModelSpec.catalog;
    expect(c.length, 3);
    expect(c.map((m) => m.id).toSet().length, 3);
    for (var i = 1; i < c.length; i++) {
      expect(c[i].sizeMb, greaterThan(c[i - 1].sizeMb));
      expect(c[i].requiredRamMb, greaterThan(c[i - 1].requiredRamMb));
    }
    for (final m in c) {
      expect(m.downloadUrl.endsWith('.gguf'), isTrue);
      expect(m.fileName.endsWith('.gguf'), isTrue);
    }
  });

  test('recommendedThreads uses performance cores only (2..4)', () {
    expect(LocalLlmClient.recommendedThreads(4), 2);
    expect(LocalLlmClient.recommendedThreads(8), 4);
    expect(LocalLlmClient.recommendedThreads(16), 4);
    expect(LocalLlmClient.recommendedThreads(2), 2);
  });

  test('stripThinking removes think blocks', () {
    expect(LocalLlmClient.stripThinking('<think>x y</think>\nمرحبا'), 'مرحبا');
    expect(LocalLlmClient.stripThinking('hi <think>unfinished'), 'hi ');
  });

  test('sanitizeTitle cleans and validates AI titles', () {
    expect(AiChatNotifier.sanitizeTitle('"تنظيم وقت المذاكرة."\n'),
        'تنظيم وقت المذاكرة');
    expect(AiChatNotifier.sanitizeTitle('<think>a</think>Plan my week'),
        'Plan my week');
    expect(AiChatNotifier.sanitizeTitle(null), isNull);
    expect(AiChatNotifier.sanitizeTitle('x'), isNull);
    expect(AiChatNotifier.sanitizeTitle('a' * 80), isNull);
  });
}
