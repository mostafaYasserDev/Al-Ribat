import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers.dart';
import '../../../core/constants/prayer_phase.dart';
import '../../../core/errors/app_failure.dart';
import '../../activities/domain/activity_item.dart';
import '../../projects/data/project_metadata_service.dart';
import '../domain/ai_tool_call.dart';

class AiToolExecutor {
  const AiToolExecutor();

  Future<void> execute(Ref ref, AiToolCall call) async {
    final now = DateTime.now();
    switch (call) {
      case AddActivityToolCall():
        final rep = _parseRepetition(call.repetition);
        final parsedType = _parseType(call.type);
        final parsedPrayer = _parsePrayer(call.linkedPrayer);
        final effectiveType =
            parsedType != ActivityType.independent && parsedPrayer == null
                ? ActivityType.independent
                : parsedType;
        final todayStr =
            '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
        final activity = ActivityItem(
          id: 'ai_${now.microsecondsSinceEpoch}',
          title: call.title,
          repetition: rep,
          targetDate: rep == ActivityRepetition.once ? todayStr : null,
          repeatDays: rep == ActivityRepetition.weekly
              ? [now.weekday]
              : (rep == ActivityRepetition.monthly ? [now.day] : const []),
          type: effectiveType,
          linkedPrayer:
              effectiveType == ActivityType.independent ? null : parsedPrayer,
          projectName:
              call.projectName?.isNotEmpty == true ? call.projectName : null,
          createdAt: now,
        );
        await ref.read(activitiesProvider.notifier).addActivity(activity);

      case EditActivityToolCall():
        final target = _findByTitle(ref, call.targetTitle, allowFuzzy: true);
        final newType = call.newType != null ? _parseType(call.newType!) : null;
        final newRep = call.newRepetition != null
            ? _parseRepetition(call.newRepetition!)
            : null;
        final todayStr =
            '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
        final updated = target.copyWith(
          title: call.newTitle?.isNotEmpty == true ? call.newTitle : null,
          repetition: newRep,
          targetDate:
              newRep == ActivityRepetition.once && target.targetDate == null
                  ? todayStr
                  : null,
          repeatDays: switch (newRep) {
            ActivityRepetition.weekly when target.repeatDays.isEmpty => [
                now.weekday
              ],
            ActivityRepetition.monthly when target.repeatDays.isEmpty => [
                now.day
              ],
            _ => null,
          },
          type: newType,
          linkedPrayer: call.newLinkedPrayer != null
              ? _parsePrayer(call.newLinkedPrayer)
              : null,
          clearLinkedPrayer: newType == ActivityType.independent,
        );
        await ref.read(activitiesProvider.notifier).updateActivity(updated);

      case DeleteActivityToolCall():
        final target = _findByTitle(ref, call.targetTitle, allowFuzzy: false);
        await ref.read(activitiesProvider.notifier).deleteActivity(target.id);

      case CreateProjectToolCall():
        final existingInfo = ProjectGroupsService.getProjectInfo(call.name);
        await ProjectGroupsService.saveProjectInfo(
          call.name,
          description: call.description ?? existingInfo?.description,
          iconName: existingInfo?.iconName,
          colorHex: existingInfo?.colorHex,
        );
        ref.read(projectsMetadataRevisionProvider.notifier).state++;
        if (call.tasks.isNotEmpty) {
          final items = [
            for (var i = 0; i < call.tasks.length; i++)
              ActivityItem(
                id: 'ai_proj_${now.microsecondsSinceEpoch}_$i',
                title: call.tasks[i],
                repetition: ActivityRepetition.open,
                projectName: call.name,
                createdAt: now,
              ),
          ];
          await ref
              .read(activitiesProvider.notifier)
              .addMultipleActivities(items);
        }
    }
  }

  ActivityItem _findByTitle(
    Ref ref,
    String title, {
    required bool allowFuzzy,
  }) {
    final list = ref.read(activitiesProvider).valueOrNull ?? const [];
    final q = title.trim().toLowerCase();
    final exact = list.where((a) => a.title.trim().toLowerCase() == q).toList();
    if (exact.isNotEmpty) return exact.first;

    if (allowFuzzy) {
      final fuzzy =
          list.where((a) => a.title.trim().toLowerCase().contains(q)).toList();
      if (fuzzy.length == 1) return fuzzy.first;
      if (fuzzy.length > 1) {
        throw ValidationFailure(
          ActiveL10n.current.aiToolAmbiguousActivity(title.trim()),
        );
      }
    }

    throw ValidationFailure(
        ActiveL10n.current.aiToolActivityNotFound(title.trim()));
  }

  ActivityRepetition _parseRepetition(String value) => switch (value) {
        'once' => ActivityRepetition.once,
        'weekly' => ActivityRepetition.weekly,
        'monthly' => ActivityRepetition.monthly,
        'open' => ActivityRepetition.open,
        _ => ActivityRepetition.daily,
      };

  ActivityType _parseType(String value) => switch (value) {
        'beforePrayer' => ActivityType.beforePrayer,
        'afterPrayer' => ActivityType.afterPrayer,
        _ => ActivityType.independent,
      };

  PrayerPhase? _parsePrayer(String? value) => switch (value) {
        'fajr' => PrayerPhase.fajr,
        'dhuhr' => PrayerPhase.dhuhr,
        'asr' => PrayerPhase.asr,
        'maghrib' => PrayerPhase.maghrib,
        'isha' => PrayerPhase.isha,
        _ => null,
      };
}
