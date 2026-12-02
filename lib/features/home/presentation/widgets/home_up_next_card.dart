import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/activity_schedule.dart';
import 'package:al_ribat/core/arabic_duration.dart';
import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/brain_dump/application/brain_dump_provider.dart';
import 'package:al_ribat/features/brain_dump/presentation/brain_dump_sheet.dart';
import 'package:al_ribat/features/focus/application/active_focus_notifier.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';

/// Compact "Anti-Zombie" compass answering:
/// 1. What's done in this prayer window?
/// 2. What single task is up next right now?
/// 3. What prayer window is coming next?
class HomeUpNextCard extends ConsumerWidget {
  const HomeUpNextCard({
    super.key,
    required this.activities,
    required this.activePhase,
    required this.nextPrayer,
    required this.selectedDate,
    required this.todayStr,
  });

  final List<ActivityItem> activities;
  final PrayerPhase activePhase;
  final PrayerTime nextPrayer;
  final DateTime selectedDate;
  final String todayStr;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phaseActs = activitiesForPhase(activities, activePhase, selectedDate);
    final indActs = independentActivities(activities, selectedDate);
    final pool = phaseActs.isNotEmpty ? phaseActs : indActs;
    final inboxCount = ref.watch(brainDumpProvider).length;

    if (pool.isEmpty && inboxCount == 0) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    final doneCount = pool
        .where((a) => a.isDoneOn(todayStr) || a.isSkippedOn(todayStr))
        .length;
    final nextTask = pool
        .where((a) => !a.isDoneOn(todayStr) && !a.isSkippedOn(todayStr))
        .firstOrNull;
    final remainToNext = nextPrayer.time.difference(DateTime.now());
    final remainText = remainToNext.inMinutes > 0
        ? 'القادم: ${nextPrayer.phase.arabicName} (${ArabicTimeFormatter.formatRemaining(remainToNext)})'
        : 'القادم: ${nextPrayer.phase.arabicName}';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: isDark ? 0.22 : 0.14),
          width: 0.8,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.explore_rounded,
                size: 17,
                color: colorScheme.primary,
              ),
              const SizedBox(width: 7),
              Text(
                'عليه الدور الآن',
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 8),
              if (pool.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'أنجزت $doneCount من ${pool.length}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              const Spacer(),
              if (inboxCount > 0)
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => BrainDumpSheet.open(context),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF5856D6).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$inboxCount في التفريغ',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5856D6),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (nextTask != null)
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nextTask.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        remainText,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 11.5,
                          color: colorScheme.onSurface.withValues(alpha: 0.58),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filledTonal(
                  tooltip: 'ابدأ تركيز',
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    ref.read(activeFocusProvider.notifier).startUntilPrayer(
                          title: nextTask.title,
                          nextPrayerTime: nextPrayer.time,
                          linkedActivityId: nextTask.id,
                          linkedActivityTitle: nextTask.title,
                          projectName: nextTask.projectName,
                        );
                    appSnack(context, 'بدأ التركيز على «${nextTask.title}»');
                  },
                  icon: const Icon(Icons.play_arrow_rounded, size: 19),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 4),
                IconButton.filled(
                  tooltip: 'تم',
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    ref
                        .read(activitiesProvider.notifier)
                        .toggleDone(nextTask, todayStr);
                  },
                  icon: const Icon(Icons.check_rounded, size: 18),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            )
          else if (pool.isNotEmpty)
            Text(
              'أحسنت! أنجزت كل مهام هذا الوقت ✓ · $remainText',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF34C759),
              ),
            )
          else
            InkWell(
              onTap: () => BrainDumpSheet.open(context),
              child: Text(
                'لديك $inboxCount أفكار في صندوق التفريغ — اضغط لفرزها الآن',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF5856D6),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
