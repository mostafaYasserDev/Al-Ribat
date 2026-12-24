import 'package:al_ribat/core/theme/app_theme.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_prompt_builder.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_providers.dart';
import 'package:al_ribat/features/ai_assistant/data/local_llm_client.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_context_snapshot.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_local_model_spec.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_user_style_profile.dart';
import 'package:al_ribat/features/ai_assistant/presentation/widgets/ai_model_download_sheet.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog contains a single strong GGUF model (Qwen 3 4B Q5)', () {
    final c = LocalModelSpec.catalog;
    expect(c.length, 1);
    expect(c.first.id, 'qwen3-4b-2507-q5');
    expect(c.first.downloadUrl.endsWith('.gguf'), isTrue);
    expect(c.first.fileName.endsWith('.gguf'), isTrue);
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

  test('AiPromptBuilder includes prayer priority and ribat_action for local 4B',
      () {
    const emptySnapshot = AiContextSnapshot(
      currentTimeLabel: '',
      activitiesLines: [],
      completedToday: 0,
      dueToday: 0,
      prayerLines: [],
      prayerSlots: [],
      projectLines: [],
      fullReflectionLines: [],
      workSessionLines: [],
      totalFocusMinutesWeek: 0,
    );
    final prompt = AiPromptBuilder.build(
      snapshot: emptySnapshot,
      style: const AiUserStyleProfile(),
      localeCode: 'ar',
      isLocal: true,
    );
    expect(prompt, contains('أنت «رباط»'));
    expect(prompt, contains('الصلاة المكتوبة في وقتها'));
    expect(prompt, contains('ribat_action'));
  });

  testWidgets('showModelDownloadSheet shows completed state when downloaded',
      (tester) async {
    final spec = LocalModelSpec.catalog.first;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadedModelsProvider.overrideWith(
            (ref) async => {spec.id: '/tmp/${spec.fileName}'},
          ),
        ],
        child: MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: AppTheme.lightTheme,
          home: Builder(
            builder: (ctx) => Scaffold(
              body: Center(
                child: ElevatedButton(
                  onPressed: () => showModelDownloadSheet(ctx, spec),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('اكتمل التنزيل وجاهز للاستخدام'), findsOneWidget);
    expect(find.text('بدء التنزيل'), findsNothing);
    expect(find.text('تم'), findsOneWidget);
  });
}
