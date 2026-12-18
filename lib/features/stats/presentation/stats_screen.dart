import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/features/projects/presentation/widgets/anchored_popover.dart';
import 'package:al_ribat/features/reflections/presentation/widgets/apple_morph_route.dart';

import 'widgets/stats_overview_cards.dart';
import 'widgets/stats_scoped_sections.dart';

class StatsScreen extends ConsumerStatefulWidget {
  const StatsScreen({super.key});

  /// Opens [StatsScreen] with an Apple spatial morph from [sourceContext].
  static Future<void> open(
    BuildContext context, {
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 12,
  }) {
    final sourceRect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push<void>(
      AppleMorphRoute<void>(
        sourceRect: sourceRect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => const StatsScreen(),
      ),
    );
  }

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  final _helpKey = GlobalKey();
  int _scopeIndex = 0; // 0: الكل, 1: المشاريع, 2: الأنشطة
  String? _selectedProjectName;
  String? _selectedActivityId;
  final _activitySearchCtrl = TextEditingController();

  @override
  void dispose() {
    _activitySearchCtrl.dispose();
    super.dispose();
  }

  void _showHelpPopover(BuildContext anchorContext) {
    HapticFeedback.selectionClick();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);

    showAnchoredPopover(
      anchorContext,
      width: 310,
      preferAbove: false,
      anchorRadius: 11,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: const Color(0xFF007AFF).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(
                    Icons.help_outline_rounded,
                    size: 17,
                    color: Color(0xFF007AFF),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'دليل قراءة الإحصائيات',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 0.6, thickness: 0.6, color: dividerColor),
          const Padding(
            padding: EdgeInsets.fromLTRB(14, 10, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatsHelpItem(
                  icon: Icons.donut_large_rounded,
                  color: Color(0xFF1F6F4A),
                  title: 'حلقة الالتزام الأسبوعي',
                  desc:
                      'تقيس نسبة ما أنجزته مقارنةً بكل المهام المستحقة من السبت حتى اليوم — لتعكس التزامك الحقيقي.',
                ),
                SizedBox(height: 10),
                StatsHelpItem(
                  icon: Icons.local_fire_department_rounded,
                  color: Color(0xFFFF9500),
                  title: 'سلسلة الثبات (Streak)',
                  desc:
                      'عدد الأيام المتتالية التي أنجزت فيها؛ المداومة على القليل تصنع أثراً عظيماً.',
                ),
                SizedBox(height: 10),
                StatsHelpItem(
                  icon: Icons.bar_chart_rounded,
                  color: Color(0xFF007AFF),
                  title: 'نبض الأسبوع وخريطة الصلوات',
                  desc:
                      'تكشف لك أيام نشاطك وفتورك، وأي صلاة تحقق عندها أعلى إنتاجية لتستثمر وقتك فيها.',
                ),
                SizedBox(height: 10),
                StatsHelpItem(
                  icon: Icons.warning_amber_rounded,
                  color: Color(0xFFFF3B30),
                  title: 'النشاط الأكثر تخطياً',
                  desc:
                      'إشارة لتبسيط هذا النشاط أو نقله لصلاة أنسب بدلاً من تراكم تخطيه.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final stats = ref.watch(statsProvider);
    final streak = ref.watch(streakProvider).valueOrNull ?? 0;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Text(
            AppLocalizations.of(context).statsTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 12),
              child: GestureDetector(
                key: _helpKey,
                onTap: () =>
                    _showHelpPopover(_helpKey.currentContext ?? context),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFF007AFF).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.help_outline_rounded,
                    size: 19,
                    color: Color(0xFF007AFF),
                  ),
                ),
              ),
            ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.6),
            child: Container(height: 0.6, color: dividerColor),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
              child: StatsScopeBar(
                selectedIndex: _scopeIndex,
                onChanged: (idx) {
                  HapticFeedback.selectionClick();
                  setState(() => _scopeIndex = idx);
                },
              ),
            ),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 240),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: switch (_scopeIndex) {
                      1 => StatsProjectSection(
                          key: const ValueKey('scope_projects'),
                          selectedProjectName: _selectedProjectName,
                          onSelectProject: (name) =>
                              setState(() => _selectedProjectName = name),
                          cardColor: cardColor,
                          dividerColor: dividerColor,
                        ),
                      2 => StatsActivitySection(
                          key: const ValueKey('scope_activities'),
                          searchController: _activitySearchCtrl,
                          selectedActivityId: _selectedActivityId,
                          onSearchChanged: () => setState(() {}),
                          onSelectActivity: (id) =>
                              setState(() => _selectedActivityId = id),
                          cardColor: cardColor,
                          dividerColor: dividerColor,
                        ),
                      _ => Column(
                          key: const ValueKey('scope_all'),
                          children: [
                            StatsHeroCard(
                              stats: stats,
                              streak: streak,
                              cardColor: cardColor,
                              dividerColor: dividerColor,
                            ),
                            const SizedBox(height: 14),
                            StatsSmartInsightsCard(
                              stats: stats,
                              cardColor: cardColor,
                              dividerColor: dividerColor,
                            ),
                            const SizedBox(height: 14),
                            StatsWeeklyPulseCard(
                              dailyCounts: stats.weeklyDailyCounts,
                              cardColor: cardColor,
                              dividerColor: dividerColor,
                            ),
                            const SizedBox(height: 14),
                            StatsPillarsGrid(
                              stats: stats,
                              cardColor: cardColor,
                              dividerColor: dividerColor,
                            ),
                            const SizedBox(height: 14),
                            StatsPrayerDistributionCard(
                              byPhase: stats.byPhase,
                              cardColor: cardColor,
                              dividerColor: dividerColor,
                            ),
                          ],
                        ),
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
