import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Files that have been completely migrated to AppLocalizations (0 hardcoded
/// Arabic string literals allowed). Add each finished file here per phase!
const List<String> _zeroHardcodedArabicFiles = [
  'lib/app/shell/app_shell.dart',
  'lib/core/ui_confirm.dart',
  'lib/features/settings/presentation/settings_screen.dart',
  'lib/features/settings/presentation/pages/language_settings_page.dart',
  'lib/features/settings/presentation/pages/prayer_location_settings_page.dart',
  'lib/features/settings/presentation/pages/notifications_timing_settings_page.dart',
  'lib/features/settings/presentation/widgets/app_lock_sheet.dart',
  'lib/features/settings/presentation/pages/quotes_settings_page.dart',
  'lib/features/settings/presentation/pages/about_app_screen.dart',
  'lib/features/settings/presentation/pages/sync_backup_settings_page.dart',
  'lib/features/home/presentation/home_screen.dart',
  'lib/features/home/presentation/widgets/home_date_pill.dart',
  'lib/features/home/presentation/widgets/home_activities_sections.dart',
  'lib/features/projects/presentation/projects_screen.dart',
  'lib/features/projects/presentation/widgets/projects_grid_view.dart',
  'lib/features/projects/presentation/widgets/new_project_dialog.dart',
  'lib/features/projects/presentation/widgets/project_details_dialogs.dart',
  'lib/features/projects/presentation/project_details_screen.dart',
  'lib/features/projects/presentation/widgets/bulk_assign_tasks_sheet.dart',
  'lib/features/activities/presentation/widgets/activity_action_tile.dart',
  'lib/features/activities/presentation/widgets/add_activity_sheet.dart',
  'lib/features/stats/presentation/stats_screen.dart',
  'lib/features/stats/presentation/widgets/stats_overview_cards.dart',
  'lib/features/stats/presentation/widgets/stats_scoped_sections.dart',
  'lib/features/focus/presentation/focus_sessions_screen.dart',
  'lib/features/focus/presentation/widgets/focus_mode_selector.dart',
  'lib/features/focus/presentation/widgets/focus_linked_task_card.dart',
  'lib/features/focus/presentation/widgets/focus_timer_card.dart',
  'lib/features/focus/presentation/widgets/focus_mini_player.dart',
  'lib/features/focus/presentation/widgets/focus_full_screen_zen.dart',
  'lib/features/focus/presentation/widgets/focus_session_controls.dart',
  'lib/features/focus/presentation/widgets/focus_history_sheet.dart',
  'lib/features/focus/presentation/widgets/focus_session_tile.dart',
  'lib/features/focus/presentation/widgets/focus_completion_sheet.dart',
  'lib/features/reflections/presentation/widgets/reflection_dialogs.dart',
  'lib/features/reflections/presentation/widgets/reflection_card.dart',
  'lib/features/reflections/presentation/reflection_history_screen.dart',
  'lib/features/reflections/presentation/widgets/reflection_view_modes.dart',
  'lib/features/brain_dump/presentation/brain_dump_screen.dart',
  'lib/features/brain_dump/presentation/widgets/brain_dump_triage_card.dart',
  'lib/features/ai_assistant/presentation/ai_chat_screen.dart',
  'lib/features/ai_assistant/presentation/ai_settings_page.dart',
  'lib/features/ai_assistant/presentation/widgets/ai_setup_and_review.dart',
  'lib/features/ai_assistant/presentation/widgets/ai_chat_bubble.dart',
  'lib/features/ai_assistant/presentation/widgets/ai_model_download_sheet.dart',
  'lib/features/ai_assistant/presentation/widgets/ai_download_floating_pill.dart',
  'lib/features/ai_assistant/presentation/widgets/ai_proactive_banner.dart',
  'lib/features/activities/presentation/widgets/activity_details_sheet.dart',
  'lib/features/activities/presentation/widgets/activity_add_progress_sheet.dart',
  'lib/features/activities/presentation/widgets/add_activity/project_link_editor.dart',
  'lib/features/activities/presentation/widgets/add_activity/add_activity_common_widgets.dart',
  'lib/features/activities/presentation/widgets/independent_activities_card.dart',
  'lib/features/projects/presentation/widgets/project_task_actions.dart',
  'lib/features/projects/presentation/widgets/project_task_details_dialog.dart',
  'lib/features/projects/presentation/widgets/projects_overview_header.dart',
  'lib/features/projects/presentation/widgets/project_group_accordion.dart',
  'lib/features/projects/presentation/widgets/project_grid_card.dart',
  'lib/features/projects/presentation/widgets/project_details_header.dart',
  'lib/features/projects/presentation/widgets/anchored_popover.dart',
  'lib/features/prayer/presentation/widgets/prayer_card.dart',
  'lib/app/shell/app_shell_location_dialog.dart',
  'lib/features/settings/presentation/widgets/app_lock_wrapper.dart',
  'lib/core/widgets/arabic_date_popover.dart',
  'lib/core/ui/error_view.dart',
  'lib/services/google/google_account_service.dart',
  'lib/services/google/google_drive_backup_service.dart',
  'lib/services/cloud_sync_service.dart',
  'lib/services/calendar/google_calendar_sync_service.dart',
  'lib/services/calendar/ics_export_service.dart',
  'lib/services/backup_export_service.dart',
  'lib/services/backup/local_auto_backup_service.dart',
  'lib/services/focus_foreground_service.dart',
  'lib/services/notification_service.dart',
  'lib/features/stats/application/stats_helpers.dart',
  'lib/features/stats/application/scoped_stats.dart',
  'lib/core/utils/hijri_date.dart',
  'lib/services/motivation_quotes.dart',
  'lib/features/ai_assistant/domain/ai_local_model_spec.dart',
  'lib/features/ai_assistant/application/ai_proactive_engine.dart',
  'lib/features/ai_assistant/data/groq_client.dart',
  'lib/features/ai_assistant/data/local_llm_client.dart',
  'lib/features/ai_assistant/data/model_download_manager.dart',
  'lib/features/focus/domain/focus_time_formatter.dart',
  'lib/features/focus/domain/active_focus_state.dart',
  'lib/core/widgets/arabic_time_picker.dart',
  'lib/features/ai_assistant/application/ai_tool_executor.dart',
  'lib/features/ai_assistant/domain/ai_chat_session.dart',
  'lib/features/ai_assistant/data/ai_settings_hive_repo.dart',
  'lib/features/ai_assistant/data/ai_conversation_hive_repo.dart',
];

void main() {
  final arabicRe = RegExp(r'[\u0600-\u06FF]');
  final placeholderRe = RegExp(r'\{([a-zA-Z_][a-zA-Z0-9_]*)\}');

  test('All 6 ARB files have 100% key, non-empty, and placeholder parity', () {
    final arData = jsonDecode(
      File('lib/l10n/app_ar.arb').readAsStringSync(),
    ) as Map<String, dynamic>;
    final arKeys = arData.keys.where((k) => !k.startsWith('@')).toSet();

    for (final code in ['en', 'id', 'tr', 'fr', 'ur']) {
      final path = 'lib/l10n/app_$code.arb';
      final data = jsonDecode(
        File(path).readAsStringSync(),
      ) as Map<String, dynamic>;
      final keys = data.keys.where((k) => !k.startsWith('@')).toSet();

      expect(
        arKeys.difference(keys),
        isEmpty,
        reason: '$path is missing keys',
      );

      for (final key in arKeys) {
        final val = (data[key] ?? '').toString().trim();
        expect(val, isNotEmpty, reason: '$path has empty value for "$key"');

        final expectedPh = placeholderRe
            .allMatches(arData[key].toString())
            .map((m) => m.group(1))
            .toSet();
        final actualPh =
            placeholderRe.allMatches(val).map((m) => m.group(1)).toSet();
        expect(
          actualPh,
          expectedPh,
          reason: '$path placeholder mismatch for "$key"',
        );
      }
    }
  });

  test('Completed UI files contain zero hardcoded Arabic string literals', () {
    for (final path in _zeroHardcodedArabicFiles) {
      final lines = File(path).readAsLinesSync();
      final violations = <String>[];
      for (var i = 0; i < lines.length; i++) {
        final s = lines[i].trim();
        if (s.startsWith('//') || s.startsWith('///') || s.startsWith('*')) {
          continue;
        }
        if (arabicRe.hasMatch(lines[i]) &&
            (lines[i].contains("'") || lines[i].contains('"'))) {
          violations.add('L${i + 1}: $s');
        }
      }
      expect(
        violations,
        isEmpty,
        reason: '$path must not contain hardcoded Arabic literals:\n'
            '${violations.join('\n')}',
      );
    }
  });
}
