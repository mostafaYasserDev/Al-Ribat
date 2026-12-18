import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'project_task_tile.dart';

class GeneralTasksBottomCard extends StatefulWidget {
  const GeneralTasksBottomCard({
    super.key,
    required this.tasks,
    required this.onToggleDone,
    required this.onOpenDetails,
  });

  final List<ActivityItem> tasks;
  final ValueChanged<ActivityItem> onToggleDone;
  final void Function(ActivityItem task, BuildContext anchorContext)
      onOpenDetails;

  @override
  State<GeneralTasksBottomCard> createState() => _GeneralTasksBottomCardState();
}

class _GeneralTasksBottomCardState extends State<GeneralTasksBottomCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    if (widget.tasks.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
    final now = DateTime.now();
    final todayStr =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
    final doneCount = widget.tasks.where((a) {
      return a.isSingleCompletion
          ? a.historyDates.isNotEmpty
          : a.isDoneOn(todayStr);
    }).length;
    final total = widget.tasks.length;
    final progress = total > 0 ? (doneCount / total).clamp(0.0, 1.0) : 0.0;
    final allDone = doneCount == total;
    final accent = allDone ? const Color(0xFF34C759) : colorScheme.primary;

    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.06),
            width: 0.8,
          ),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.025),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _expanded = !_expanded);
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          allDone
                              ? Icons.task_alt_rounded
                              : Icons.inbox_rounded,
                          size: 20,
                          color: accent,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppLocalizations.of(context).projectsGeneralTasks,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5,
                              ),
                            ),
                            const SizedBox(height: 5),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: TweenAnimationBuilder<double>(
                                tween: Tween<double>(begin: 0, end: progress),
                                duration: const Duration(milliseconds: 380),
                                curve: Curves.easeOutCubic,
                                builder: (ctx, val, _) =>
                                    LinearProgressIndicator(
                                  value: val,
                                  minHeight: 3,
                                  backgroundColor:
                                      accent.withValues(alpha: 0.12),
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(accent),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.11),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$doneCount/$total',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: accent,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      AnimatedRotation(
                        turns: _expanded ? 0.5 : 0.0,
                        duration: const Duration(milliseconds: 220),
                        curve: Curves.easeOutCubic,
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: colorScheme.onSurface.withValues(alpha: 0.45),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: _expanded
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Divider(
                          height: 0.6,
                          thickness: 0.6,
                          color: colorScheme.onSurface.withValues(alpha: 0.08),
                        ),
                        for (var i = 0; i < widget.tasks.length; i++) ...[
                          ProjectTaskTile(
                            task: widget.tasks[i],
                            onToggleDone: () =>
                                widget.onToggleDone(widget.tasks[i]),
                            onOpenDetails: (anchorCtx) => widget.onOpenDetails(
                                widget.tasks[i], anchorCtx),
                          ),
                          if (i < widget.tasks.length - 1)
                            Divider(
                              height: 0.6,
                              thickness: 0.6,
                              indent: 52,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.07),
                            ),
                        ],
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
