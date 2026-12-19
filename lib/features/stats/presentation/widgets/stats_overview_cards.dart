import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:al_ribat/core/constants/prayer_phase.dart';
import 'package:al_ribat/features/home/presentation/widgets/home_prayer_hero_card.dart';
import 'package:al_ribat/features/stats/domain/stats_snapshot.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

class StatsHeroCard extends StatelessWidget {
  const StatsHeroCard({
    super.key,
    required this.stats,
    required this.streak,
    required this.cardColor,
    required this.dividerColor,
  });

  final StatsSnapshot stats;
  final int streak;
  final Color cardColor;
  final Color dividerColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final colorScheme = theme.colorScheme;
    final rate = stats.completionRateThisWeek.clamp(0.0, 1.0);

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: dividerColor, width: 0.7),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: rate),
            duration: const Duration(milliseconds: 780),
            curve: Curves.easeOutCubic,
            builder: (context, animVal, _) {
              final pct = (animVal * 100).round();
              return SizedBox(
                width: 96,
                height: 96,
                child: CustomPaint(
                  painter: StatsRingPainter(
                    progress: animVal,
                    activeColor: colorScheme.primary,
                    trackColor: colorScheme.primary.withValues(alpha: 0.14),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$pct%',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colorScheme.primary,
                            height: 1.05,
                          ),
                        ),
                        Text(
                          l10n.statsYourConsistency,
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color:
                                colorScheme.onSurface.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.statsWeeklyConsistencyTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  stats.totalDueThisWeek == 0
                      ? l10n.statsNoDueThisWeek
                      : l10n.statsDoneOfDue(
                          stats.totalDoneThisWeek,
                          stats.totalDueThisWeek,
                        ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.65),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF9500).withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.local_fire_department_rounded,
                        size: 16,
                        color: Color(0xFFFF9500),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        l10n.statsStreakDays(streak),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFFD97706),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatsRingPainter extends CustomPainter {
  const StatsRingPainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
  });

  final double progress;
  final Color activeColor;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 9.5;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - stroke) / 2;

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;
    final activePaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(StatsRingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.activeColor != activeColor;
}

class StatsSmartInsightsCard extends StatelessWidget {
  const StatsSmartInsightsCard({
    super.key,
    required this.stats,
    required this.cardColor,
    required this.dividerColor,
  });

  final StatsSnapshot stats;
  final Color cardColor;
  final Color dividerColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: dividerColor, width: 0.7),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatsSquircleBadge(
                icon: Icons.auto_awesome_rounded,
                color: colorScheme.primary,
              ),
              const SizedBox(width: 10),
              Text(
                l10n.statsSmartInsightsTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            stats.feedbackLine,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.4,
            ),
          ),
          if (stats.mostProductivePhase != null ||
              stats.mostSkippedActivity != null) ...[
            const SizedBox(height: 12),
            Divider(height: 0.6, thickness: 0.6, color: dividerColor),
            const SizedBox(height: 10),
          ],
          if (stats.mostProductivePhase != null) ...[
            Builder(
              builder: (context) {
                final v = prayerPhaseVisual(stats.mostProductivePhase!);
                return Row(
                  children: [
                    Icon(v.icon, size: 18, color: v.color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.statsMostProductiveTime(
                          localizedPrayerName(l10n, stats.mostProductivePhase!),
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
          if (stats.mostSkippedActivity != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  size: 18,
                  color: Color(0xFFFF3B30),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.statsMostSkippedHint(stats.mostSkippedActivity!),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: const Color(0xFFFF3B30),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class StatsWeeklyPulseCard extends StatelessWidget {
  const StatsWeeklyPulseCard({
    super.key,
    required this.dailyCounts,
    required this.cardColor,
    required this.dividerColor,
  });

  final List<int> dailyCounts;
  final Color cardColor;
  final Color dividerColor;

  List<String> _dayLabels(AppLocalizations l10n) => [
        l10n.weekdaySatShort,
        l10n.weekdaySunShort,
        l10n.weekdayMonShort,
        l10n.weekdayTueShort,
        l10n.weekdayWedShort,
        l10n.weekdayThuShort,
        l10n.weekdayFriShort,
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final dayLabels = _dayLabels(l10n);
    final colorScheme = theme.colorScheme;
    final now = DateTime.now();
    // Saturday = 0 .. Friday = 6
    final todayIndex = (now.weekday + 1) % 7;
    final maxCount = dailyCounts.fold<int>(1, (m, v) => v > m ? v : m);

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: dividerColor, width: 0.7),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const StatsSquircleBadge(
                icon: Icons.bar_chart_rounded,
                color: Color(0xFF007AFF),
              ),
              const SizedBox(width: 10),
              Text(
                l10n.statsWeeklyPulseTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 108,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                final count = i < dailyCounts.length ? dailyCounts[i] : 0;
                final isToday = i == todayIndex;
                final targetFraction =
                    count == 0 ? 0.08 : (count / maxCount).clamp(0.16, 1.0);
                final barColor = isToday
                    ? colorScheme.primary
                    : (count > 0
                        ? const Color(0xFF007AFF).withValues(alpha: 0.72)
                        : colorScheme.onSurface.withValues(alpha: 0.1));

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        count > 0 ? '$count' : '',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: isToday
                              ? colorScheme.primary
                              : colorScheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                      const SizedBox(height: 4),
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0.08, end: targetFraction),
                        duration: Duration(milliseconds: 420 + i * 55),
                        curve: Curves.easeOutCubic,
                        builder: (context, frac, _) => Container(
                          width: 18,
                          height: 62 * frac,
                          decoration: BoxDecoration(
                            color: barColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        dayLabels[i],
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight:
                              isToday ? FontWeight.w800 : FontWeight.w600,
                          color: isToday
                              ? colorScheme.primary
                              : colorScheme.onSurface.withValues(alpha: 0.55),
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

class StatsPillarsGrid extends StatelessWidget {
  const StatsPillarsGrid({
    super.key,
    required this.stats,
    required this.cardColor,
    required this.dividerColor,
  });

  final StatsSnapshot stats;
  final Color cardColor;
  final Color dividerColor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _PillarTile(
                icon: Icons.task_alt_rounded,
                color: const Color(0xFF1F6F4A),
                title: l10n.statsWeeklyActivitiesTitle,
                value: stats.weeklyCompleted,
                subtitle: l10n.statsMonthPrefix(stats.monthlyCompleted),
                cardColor: cardColor,
                dividerColor: dividerColor,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _PillarTile(
                icon: Icons.timer_rounded,
                color: const Color(0xFF007AFF),
                title: l10n.statsFocusMinutesTitle,
                value: stats.focusMinutesThisWeek,
                subtitle:
                    l10n.statsSessionsCompleted(stats.workSessionsThisWeek),
                cardColor: cardColor,
                dividerColor: dividerColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _PillarTile(
                icon: Icons.auto_stories_rounded,
                color: const Color(0xFF7C3AED),
                title: l10n.statsMonthlyReflectionsTitle,
                value: stats.reflectionsThisMonth,
                subtitle: l10n.statsMonthlyReflectionsSub,
                cardColor: cardColor,
                dividerColor: dividerColor,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _PillarTile(
                icon: Icons.bolt_rounded,
                color: const Color(0xFFFF9500),
                title: l10n.statsIndependentTitle,
                value: stats.independentCompleted,
                subtitle: l10n.statsIndependentSub,
                cardColor: cardColor,
                dividerColor: dividerColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PillarTile extends StatelessWidget {
  const _PillarTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.cardColor,
    required this.dividerColor,
  });

  final IconData icon;
  final Color color;
  final String title;
  final int value;
  final String subtitle;
  final Color cardColor;
  final Color dividerColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: dividerColor, width: 0.7),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatsSquircleBadge(icon: icon, color: color),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurface.withValues(alpha: 0.72),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: value),
            duration: const Duration(milliseconds: 620),
            curve: Curves.easeOutCubic,
            builder: (context, animVal, _) => Text(
              '$animVal',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                height: 1.05,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface.withValues(alpha: 0.52),
            ),
          ),
        ],
      ),
    );
  }
}

class StatsPrayerDistributionCard extends StatelessWidget {
  const StatsPrayerDistributionCard({
    super.key,
    required this.byPhase,
    required this.cardColor,
    required this.dividerColor,
  });

  final Map<PrayerPhase, int> byPhase;
  final Color cardColor;
  final Color dividerColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final colorScheme = theme.colorScheme;
    final total = byPhase.values.fold<int>(0, (a, b) => a + b);

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: dividerColor, width: 0.7),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const StatsSquircleBadge(
                icon: Icons.mosque_rounded,
                color: Color(0xFF10B981),
              ),
              const SizedBox(width: 10),
              Text(
                l10n.statsPrayerDistributionTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...PrayerPhase.values.map((phase) {
            final count = byPhase[phase] ?? 0;
            final ratio = total == 0 ? 0.0 : (count / total).clamp(0.0, 1.0);
            final visual = prayerPhaseVisual(phase);

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(visual.icon, size: 17, color: visual.color),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          localizedPrayerName(l10n, phase),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        total == 0
                            ? '$count'
                            : '$count (${(ratio * 100).round()}%)',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: ratio),
                      duration: const Duration(milliseconds: 650),
                      curve: Curves.easeOutCubic,
                      builder: (context, val, _) => LinearProgressIndicator(
                        value: val,
                        minHeight: 7,
                        backgroundColor: visual.color.withValues(alpha: 0.13),
                        valueColor: AlwaysStoppedAnimation<Color>(visual.color),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class StatsSquircleBadge extends StatelessWidget {
  const StatsSquircleBadge(
      {super.key, required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 17, color: color),
    );
  }
}

class StatsHelpItem extends StatelessWidget {
  const StatsHelpItem({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.desc,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.13),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 15, color: color),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: TextStyle(
                  fontSize: 11.5,
                  height: 1.35,
                  color: colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
