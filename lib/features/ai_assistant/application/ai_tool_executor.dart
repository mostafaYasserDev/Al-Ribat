import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers.dart';
import '../../../core/constants/prayer_phase.dart';
import '../../../core/errors/app_failure.dart';
import '../../activities/domain/activity_item.dart';
import '../../focus/application/active_focus_notifier.dart';
import '../../projects/data/project_metadata_service.dart';
import '../../settings/domain/app_settings.dart';
import '../application/ai_providers.dart';
import '../domain/ai_tool_call.dart';
import '../domain/ai_user_style_profile.dart';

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
        final parsedType =
            call.newType != null ? _parseType(call.newType!) : null;
        final newRep = call.newRepetition != null
            ? _parseRepetition(call.newRepetition!)
            : null;
        final effectiveRep = newRep ?? target.repetition;
        final parsedPrayer = call.newLinkedPrayer != null
            ? _parsePrayer(call.newLinkedPrayer)
            : target.linkedPrayer;
        final rawType = parsedType ?? target.type;
        final effectiveType =
            rawType != ActivityType.independent && parsedPrayer == null
                ? ActivityType.independent
                : rawType;
        final todayStr =
            '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
        final List<int>? updatedRepeatDays = newRep == null
            ? null
            : switch (newRep) {
                ActivityRepetition.weekly => () {
                    final valid = target.repeatDays
                        .where((d) => d >= 1 && d <= 7)
                        .toList();
                    return valid.isNotEmpty ? valid : [now.weekday];
                  }(),
                ActivityRepetition.monthly => () {
                    final valid = target.repeatDays
                        .where((d) => d >= 1 && d <= 31)
                        .toList();
                    return valid.isNotEmpty ? valid : [now.day];
                  }(),
                _ => const <int>[],
              };
        final updated = target.copyWith(
          title: call.newTitle?.isNotEmpty == true ? call.newTitle : null,
          repetition: effectiveRep,
          targetDate:
              newRep == ActivityRepetition.once && target.targetDate == null
                  ? todayStr
                  : null,
          clearTargetDate: newRep != null && newRep != ActivityRepetition.once,
          repeatDays: updatedRepeatDays,
          type: effectiveType,
          linkedPrayer:
              effectiveType == ActivityType.independent ? null : parsedPrayer,
          clearLinkedPrayer: effectiveType == ActivityType.independent,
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

      case CompleteActivityToolCall():
        final target = _findByTitle(ref, call.targetTitle, allowFuzzy: true);
        final todayStr =
            '${now.year.toString().padLeft(4, '0')}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
        await ref
            .read(activitiesProvider.notifier)
            .toggleDone(target, todayStr);

      case StartFocusSessionToolCall():
        await ref.read(activeFocusProvider.notifier).startSession(
              title: call.title.isNotEmpty
                  ? call.title
                  : ActiveL10n.current.aiQuickFocusChip,
              plannedMinutes: call.durationMinutes.clamp(1, 240),
            );

      case AddReflectionToolCall():
        if (call.text.trim().isNotEmpty) {
          await ref.read(reflectionsProvider.notifier).add(
                call.text,
                title: call.title,
                mood: call.mood,
              );
        }

      case ToggleProjectHomeVisibilityToolCall():
        final cur =
            ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
        final next = Map<String, bool>.from(cur.projectHomeVisibility);
        final key = call.projectName.trim();
        if (key.isNotEmpty) {
          if (call.visible == cur.showProjectTasksOnHome) {
            next.remove(key);
          } else {
            next[key] = call.visible;
          }
          await ref
              .read(settingsProvider.notifier)
              .updateSettings(cur.copyWith(projectHomeVisibility: next));
        }

      case UpdateThemeModeToolCall():
        final cur =
            ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
        final mode = switch (call.mode) {
          'dark' => AppThemeMode.dark,
          'light' => AppThemeMode.light,
          _ => AppThemeMode.system,
        };
        await ref
            .read(settingsProvider.notifier)
            .updateSettings(cur.copyWith(themeMode: mode));

      case UpdateUserStyleToolCall():
        var next = ref.read(aiUserStyleProvider);
        if (call.tone != null) {
          final parsedTone = AiTonePreference.values
              .where((e) => e.name == call.tone)
              .firstOrNull;
          if (parsedTone != null) {
            next = next.copyWith(tonePreference: parsedTone);
          }
        }
        if (call.verbosity != null) {
          final parsedVerb = AiVerbosity.values
              .where((e) => e.name == call.verbosity)
              .firstOrNull;
          if (parsedVerb != null) {
            next = next.copyWith(verbosity: parsedVerb);
          }
        }
        if (call.preferenceNote != null &&
            call.preferenceNote!.trim().isNotEmpty) {
          next = next.addPreference(call.preferenceNote!);
        }
        await ref.read(aiUserStyleProvider.notifier).updateProfile(next);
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
    if (exact.length == 1) return exact.first;
    if (exact.length > 1) {
      throw ValidationFailure(
        ActiveL10n.current.aiToolAmbiguousActivity(title.trim()),
      );
    }

    if (allowFuzzy && q.length >= 3) {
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
