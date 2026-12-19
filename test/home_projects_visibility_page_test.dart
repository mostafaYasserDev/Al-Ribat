import 'dart:io';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_theme.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/domain/activity_repository.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/domain/settings_repository.dart';
import 'package:al_ribat/features/settings/presentation/pages/home_projects_visibility_page.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';

class _FakeSettingsRepo implements SettingsRepository {
  AppSettings current = AppSettings.defaults;

  @override
  Future<AppSettings> load() async => current;

  @override
  Future<void> saveSettings(AppSettings settings) async {
    current = settings;
  }
}

class _FakeActivityRepo implements ActivityRepository {
  _FakeActivityRepo(this.items);
  final List<ActivityItem> items;

  @override
  Future<List<ActivityItem>> loadAll() async => items;

  @override
  Future<void> save(ActivityItem item) async {}

  @override
  Future<void> delete(String id) async {}

  @override
  Future<void> reorder(List<ActivityItem> next) async {}
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final dir =
        await Directory.systemTemp.createTemp('al_ribat_home_vis_test_');
    Hive.init(dir.path);
    await Hive.openBox<String>('meta_box');
    await Hive.openBox<String>('activities_box');
  });

  testWidgets(
      'HomeProjectsVisibilityPage toggles master & per-project switches',
      (tester) async {
    final settingsRepo = _FakeSettingsRepo();
    final activityRepo = _FakeActivityRepo([
      ActivityItem(
        id: '1',
        title: 'حفظ صفحة',
        projectName: 'ختمة القرآن',
        createdAt: DateTime(2026, 1, 1),
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsRepositoryProvider.overrideWithValue(settingsRepo),
          activityRepositoryProvider.overrideWithValue(activityRepo),
        ],
        child: MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.lightTheme,
          home: const Directionality(
            textDirection: TextDirection.rtl,
            child: HomeProjectsVisibilityPage(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ختمة القرآن'), findsOneWidget);
    final switches = find.byType(Switch);
    expect(switches, findsNWidgets(2));

    // Toggle per-project override on while global remains false.
    await tester.tap(switches.at(1));
    await tester.pumpAndSettle();

    expect(settingsRepo.current.showProjectTasksOnHome, isFalse);
    expect(settingsRepo.current.projectHomeVisibility['ختمة القرآن'], isTrue);
    expect(find.text('إعادة ضبط الاستثناءات'), findsOneWidget);

    // Reset overrides button clears the map cleanly.
    await tester.tap(find.text('إعادة ضبط الاستثناءات'));
    await tester.pumpAndSettle();
    expect(settingsRepo.current.projectHomeVisibility, isEmpty);
  });
}
