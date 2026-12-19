import 'package:al_ribat/core/theme/app_theme.dart';
import 'package:al_ribat/features/ai_assistant/domain/ai_tool_call.dart';
import 'package:al_ribat/features/ai_assistant/presentation/widgets/ai_tool_action_card.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
      'AiToolActionCard renders StartFocusSession at 320px with zero overflow',
      (tester) async {
    const action = ProposedToolAction(
      id: 'a1',
      call: StartFocusSessionToolCall(
        title: 'تطوير جزء من التطبيق',
        durationMinutes: 25,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.lightTheme,
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: Center(
                child: SizedBox(
                  width: 320,
                  child: AiToolActionCard(
                    messageId: 'm1',
                    action: action,
                    onRequestAdjust: (_) {},
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('بدء الجلسة'), findsOneWidget);
    expect(find.text('تعديل'), findsOneWidget);
    expect(find.text('تجاهل'), findsOneWidget);
    // Duration shown once (no duplicate chip).
    expect(find.text('25 دقيقة'), findsOneWidget);
  });
}
