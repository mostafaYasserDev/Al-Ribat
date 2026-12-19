import 'package:al_ribat/features/reflections/domain/reflection_entry.dart';
import 'package:al_ribat/features/reflections/presentation/widgets/share_reflection_sheet.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final sampleEntry = ReflectionEntry(
    id: 'r1',
    title: 'سكينة الفجر',
    text: 'الحمد لله على هدوء الصباح وبداية يوم جديد مبارك.',
    createdAt: DateTime(2026, 12, 19, 5, 30),
    moods: const ['هادئ'],
    prayerPhaseName: 'الفجر',
    linkedContextTitle: 'مشروع: حفظ جزء عم',
  );

  Widget buildSheet({Locale locale = const Locale('ar')}) {
    return ProviderScope(
      child: MaterialApp(
        locale: locale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: ShareReflectionSheet(entry: sampleEntry),
        ),
      ),
    );
  }

  testWidgets('renders studio at 320px with project hidden by default',
      (tester) async {
    tester.view.physicalSize = const Size(320, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(buildSheet());
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('مشاركة التأمل'), findsOneWidget);
    expect(find.text('سكينة الفجر'), findsOneWidget);
    expect(find.text('مشاركة كصورة PNG'), findsOneWidget);
    // Project name is hidden by default for privacy.
    expect(find.textContaining('حفظ جزء عم'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('switches style, ratio, and reveals project when toggled on',
      (tester) async {
    tester.view.physicalSize = const Size(420, 960);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(buildSheet());
    await tester.pump(const Duration(milliseconds: 200));

    await tester.tap(find.text('ورقي دافئ'));
    await tester.pump(const Duration(milliseconds: 100));

    final mainList = find.byType(ListView).first;
    await tester.drag(mainList, const Offset(0, -300));
    await tester.pump(const Duration(milliseconds: 200));

    await tester.tap(find.text('المشروع'));
    await tester.pump(const Duration(milliseconds: 100));

    await tester.drag(mainList, const Offset(0, 300));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.textContaining('حفظ جزء عم'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('renders English localization cleanly', (tester) async {
    await tester.pumpWidget(buildSheet(locale: const Locale('en')));
    await tester.pump(const Duration(milliseconds: 200));

    expect(find.text('Share reflection'), findsOneWidget);
    expect(find.text('Share as PNG image'), findsOneWidget);
    expect(find.text('Calm'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
