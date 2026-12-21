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

  test('AiPromptBuilder uses compact Arabic prompt for local Arabic users', () {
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
    expect(prompt, isNot(contains('ribat_action')));
    expect(prompt.length, lessThan(600));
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
