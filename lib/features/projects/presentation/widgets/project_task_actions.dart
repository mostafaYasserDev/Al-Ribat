import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui_confirm.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/activities/presentation/widgets/activity_add_progress_sheet.dart';
import 'package:al_ribat/features/activities/presentation/widgets/add_activity_sheet.dart';
import 'project_task_details_dialog.dart';

class ProjectTaskActions {
  static Future<void> toggleDone(
    BuildContext context,
    WidgetRef ref,
    ActivityItem task,
  ) async {
    HapticFeedback.selectionClick();
    final now = DateTime.now();
    final d =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    final wasDone = task.isSingleCompletion
        ? task.historyDates.isNotEmpty
        : task.isDoneOn(d);
    await ref.read(activitiesProvider.notifier).toggleDone(task, d);
    if (!context.mounted) return;
    if (!wasDone) {
      appSnack(
        context,
        'تم إنجاز "${task.title}" ✓',
        actionLabel: 'تراجع',
        onAction: () =>
            ref.read(activitiesProvider.notifier).toggleDone(task, d),
      );
    } else {
      appSnack(context, 'تم التراجع عن إنجاز "${task.title}"');
    }
  }

  static void openDetails(
    BuildContext anchorContext,
    WidgetRef ref,
    ActivityItem act,
  ) {
    final now = DateTime.now();
    final d =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

    showProjectTaskPopover(
      anchorContext,
      activity: act,
      dateStr: d,
      onToggleDone: () async {
        Navigator.pop(anchorContext);
        await toggleDone(anchorContext, ref, act);
      },
      onEdit: () {
        Navigator.pop(anchorContext);
        editActivity(anchorContext, ref, act);
      },
      onDelete: () async {
        final rootCtx = Navigator.of(anchorContext).context;
        Navigator.pop(anchorContext);
        final choice = await showActivityDeleteOptions(rootCtx, act.title);
        if (choice == ActivityDeleteOption.deleteCompletely) {
          await ref.read(activitiesProvider.notifier).deleteActivity(act.id);
          if (rootCtx.mounted) {
            appSnack(
              rootCtx,
              'تم حذف «${act.title}».',
              actionLabel: 'تراجع',
              onAction: () =>
                  ref.read(activitiesProvider.notifier).restoreActivity(act),
            );
          }
        } else if (choice == ActivityDeleteOption.skipToday) {
          await ref.read(activitiesProvider.notifier).toggleSkip(act, d);
          if (rootCtx.mounted) {
            appSnack(
              rootCtx,
              'تم تخطي «${act.title}» لليوم.',
              actionLabel: 'تراجع',
              onAction: () =>
                  ref.read(activitiesProvider.notifier).toggleSkip(act, d),
            );
          }
        } else if (choice == ActivityDeleteOption.endFuture) {
          final yesterday = DateTime(now.year, now.month, now.day - 1);
          final endStr =
              "${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}";
          await ref
              .read(activitiesProvider.notifier)
              .updateActivity(act.copyWith(endDate: endStr));
          if (rootCtx.mounted) {
            appSnack(
              rootCtx,
              'تم إيقاف «${act.title}» للمستقبل.',
              actionLabel: 'تراجع',
              onAction: () =>
                  ref.read(activitiesProvider.notifier).updateActivity(act),
            );
          }
        }
      },
      onAddProgress: () {
        Navigator.pop(anchorContext);
        ActivityAddProgressSheet.show(
          anchorContext,
          activity: act,
          dateStr: d,
          onAdd: (val) async {
            await ref
                .read(activitiesProvider.notifier)
                .addProgress(act, d, val);
            if (anchorContext.mounted) {
              appSnack(
                anchorContext,
                'تمت إضافة $val ${act.goalUnit ?? ""} إلى "${act.title}"',
              );
            }
          },
        );
      },
    );
  }

  static void editActivity(
    BuildContext context,
    WidgetRef ref,
    ActivityItem act,
  ) {
    AddActivitySheet.open(
      context,
      initialActivity: act,
      onSave: (h) async {
        await ref.read(activitiesProvider.notifier).updateActivity(h);
        return true;
      },
    );
  }
}
