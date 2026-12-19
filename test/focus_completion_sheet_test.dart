import 'package:al_ribat/features/focus/domain/work_session_item.dart';
import 'package:al_ribat/features/focus/presentation/widgets/focus_completion_sheet.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildSheet({
    required WorkSessionItem session,
    Locale locale = const Locale('ar'),
    bool disableAnimations = true,
  }) {
    return ProviderScope(
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: MediaQuery(
          data: MediaQueryData(
            size: const Size(320, 720),
            disableAnimations: disableAnimations,
          ),
          child: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: FocusCompletionSheet(session: session),
            ),
          ),
        ),
      ),
    );
  }

  final sampleSession = WorkSessionItem(
    id: 's1',
    name: 'مشي 5 دقائق دون هاتف',
    plannedMinutes: 5,
    startedAt: DateTime(2026, 12, 19, 10, 0),
    endedAt: DateTime(2026, 12, 19, 10, 5),
    completed: true,
    linkedActivityTitle: 'مشي 5 دقائق دون هاتف',
  );

  testWidgets('celebration view is primary and reflection starts collapsed',
      (tester) async {
    await tester.pumpWidget(buildSheet(session: sampleSession));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('مبارك! اكتملت الجلسة بحمد الله'), findsOneWidget);
    expect(find.text('حفظ واكتمال'), findsOneWidget);
    expect(find.text('إضافة شعور أو خاطرة (اختياري)'), findsOneWidget);
    expect(find.text('سعيد'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('expanding reflection shows mood pills and supports selection',
      (tester) async {
    await tester.pumpWidget(buildSheet(session: sampleSession));
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.text('إضافة شعور أو خاطرة (اختياري)'));
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('سعيد'), findsOneWidget);
    expect(find.text('هادئ'), findsOneWidget);
    expect(find.text('ممتن'), findsOneWidget);

    await tester.ensureVisible(find.text('هادئ'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('هادئ'));
    await tester.pump(const Duration(milliseconds: 150));

    // Collapse again and verify the chosen mood badge remains visible.
    await tester.tap(find.text('إضافة شعور أو خاطرة (اختياري)'));
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('هادئ'), findsOneWidget);
    expect(find.text('سعيد'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders localized mood labels in English locale',
      (tester) async {
    await tester.pumpWidget(
      buildSheet(session: sampleSession, locale: const Locale('en')),
    );
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.text('Add mood or note (optional)'));
    await tester.pump(const Duration(milliseconds: 350));

    expect(find.text('Happy'), findsOneWidget);
    expect(find.text('Calm'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
