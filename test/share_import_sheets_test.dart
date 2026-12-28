import 'package:al_ribat/core/theme/app_theme.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/projects/domain/project_aggregate.dart';
import 'package:al_ribat/features/projects/domain/project_models.dart';
import 'package:al_ribat/features/projects/data/project_share_codec.dart';
import 'package:al_ribat/features/projects/domain/project_share_package.dart';
import 'package:al_ribat/features/projects/presentation/widgets/import_project_sheet.dart';
import 'package:al_ribat/features/projects/presentation/widgets/share_project_sheet.dart';
import 'package:al_ribat/features/projects/presentation/widgets/share_project_widgets.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
      'ShareProjectSheet renders animated QR card and borderless fields',
      (tester) async {
    final task = ActivityItem(
      id: 't1',
      title: 'قراءة صفحة',
      projectName: 'مشروع القراءة',
      groupName: 'يومي',
      createdAt: DateTime(2026, 1, 1),
    );
    final aggregate = ProjectAggregate(
      name: 'مشروع القراءة',
      colorArgb: 0xFF0F3D2E,
      iconName: 'menu_book',
      groups: {
        'يومي': [task]
      },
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
              body: ShareProjectSheet(
                project: aggregate,
                groups: const [ProjectGroupInfo(name: 'يومي')],
                projectInfo: const ProjectDetailsInfo(description: 'وصف'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(TelegramStyleQrCard), findsOneWidget);
    expect(find.byType(ShareGroupedTextFieldRow), findsNWidgets(2));
    expect(find.byType(ShareMessagePreviewBubble), findsOneWidget);

    // Ensure TextFields inside ShareGroupedTextFieldRow have filled: false.
    final fields = tester.widgetList<TextField>(
      find.descendant(
        of: find.byType(ShareGroupedTextFieldRow),
        matching: find.byType(TextField),
      ),
    );
    for (final field in fields) {
      expect(field.decoration?.filled, isFalse);
    }
  });

  testWidgets('ImportProjectSheet previews pasted Telegram message safely',
      (tester) async {
    final pkg = ProjectSharePackage.fromProject(
      projectName: 'خطة الفجر',
      groups: const [ProjectGroupInfo(name: 'الصباح')],
      tasks: [
        ActivityItem(
          id: 't1',
          title: 'أذكار الصباح',
          projectName: 'خطة الفجر',
          groupName: 'الصباح',
          createdAt: DateTime(2026, 1, 1),
        ),
      ],
      exportedAt: DateTime.utc(2026, 12, 19),
    );
    final code = ProjectShareCodec.encodeToCode(pkg);
    final tgMsg = '📌 خطة الفجر\n```\n$code\n```';

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.lightTheme,
          home: const Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(body: ImportProjectSheet()),
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.enterText(find.byType(TextField), tgMsg);
    await tester.tap(find.text('معاينة المشروع'));
    await tester.pumpAndSettle();

    expect(find.text('خطة الفجر'), findsWidgets);
    expect(find.text('أذكار الصباح'), findsOneWidget);
  });
}
