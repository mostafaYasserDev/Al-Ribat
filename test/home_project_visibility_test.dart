import 'package:al_ribat/features/settings/data/app_settings_model.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppSettings Home project visibility', () {
    test('hides project tasks by default and keeps general tasks visible', () {
      const settings = AppSettings.defaults;
      expect(settings.showProjectTasksOnHome, isFalse);
      expect(settings.projectHomeVisibility, isEmpty);

      expect(settings.isProjectVisibleOnHome(null), isTrue);
      expect(settings.isProjectVisibleOnHome(''), isTrue);
      expect(settings.isProjectVisibleOnHome('   '), isTrue);
      expect(settings.isProjectVisibleOnHome('ختمة القرآن'), isFalse);
    });

    test('supports per-project overrides in both directions', () {
      final hiddenExceptOne = AppSettings.defaults.copyWith(
        showProjectTasksOnHome: false,
        projectHomeVisibility: const {'ختمة القرآن': true},
      );
      expect(hiddenExceptOne.isProjectVisibleOnHome('ختمة القرآن'), isTrue);
      expect(hiddenExceptOne.isProjectVisibleOnHome('مشروع القراءة'), isFalse);

      final shownExceptOne = AppSettings.defaults.copyWith(
        showProjectTasksOnHome: true,
        projectHomeVisibility: const {'مشروع القراءة': false},
      );
      expect(shownExceptOne.isProjectVisibleOnHome('ختمة القرآن'), isTrue);
      expect(shownExceptOne.isProjectVisibleOnHome('مشروع القراءة'), isFalse);
    });

    test('round-trips through AppSettingsModel JSON and handles legacy JSON',
        () {
      final original = AppSettings.defaults.copyWith(
        showProjectTasksOnHome: true,
        projectHomeVisibility: const {'مشروع أ': false, 'مشروع ب': true},
      );

      final json = AppSettingsModel.fromEntity(original).toJson();
      final decoded = AppSettingsModel.fromJson(json);
      expect(decoded.showProjectTasksOnHome, isTrue);
      expect(
        decoded.projectHomeVisibility,
        const {'مشروع أ': false, 'مشروع ب': true},
      );

      // Legacy settings JSON without new keys falls back safely to defaults.
      final legacy = AppSettingsModel.fromJson('{}');
      expect(legacy.showProjectTasksOnHome, isFalse);
      expect(legacy.projectHomeVisibility, isEmpty);
    });
  });
}
