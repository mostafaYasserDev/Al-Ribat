import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../../application/providers.dart';
import '../../../core/constants/prayer_phase.dart';
import '../../../core/ui/design_system.dart';
import '../../../core/ui/error_view.dart';
import '../../../core/ui/responsive_layout.dart';
import '../../../core/ui_feedback.dart';
import '../../../core/widgets/arabic_date_popover.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/features/home/domain/day_state.dart';
import 'package:al_ribat/features/prayer/domain/prayer_schedule.dart';
import 'package:al_ribat/features/prayer/domain/prayer_time.dart';
import 'package:al_ribat/features/reflections/presentation/reflection_editor_screen.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/features/stats/presentation/stats_screen.dart';
import '../../ai_assistant/presentation/ai_chat_screen.dart';
import '../../brain_dump/application/brain_dump_provider.dart';
import '../../brain_dump/presentation/brain_dump_sheet.dart';
import 'package:al_ribat/features/activities/presentation/widgets/add_activity_sheet.dart';
import '../../../services/motivation_quotes.dart';
import 'widgets/home_activities_sections.dart';
import 'widgets/home_date_pill.dart';
import 'widgets/home_prayer_hero_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key, this.onSwitchTab});

  /// Optional callback provided by [AppShell] to switch main navigation tabs.
  final ValueChanged<int>? onSwitchTab;

  @override
  ConsumerState<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends ConsumerState<HomeScreen>
    with WidgetsBindingObserver {
  Timer? _uiTicker;
  PrayerPhase? _selectedPhase;

  /// Opens the Add Activity sheet from the center dock orb in [AppShell].
  void openAddActivityFromShell({
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 27,
  }) {
    if (!mounted) return;
    final dayState = ref.read(dayStateProvider);
    final activePhase = _selectedPhase ?? dayState.currentPrayerPhase;
    _showAddActivitySheet(
      initialPhase: activePhase,
      sourceContext: sourceContext,
      sourceColor: sourceColor,
      sourceRadius: sourceRadius,
    );
  }

  DateTime _lastTickDay = () {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _uiTicker = Timer.periodic(const Duration(seconds: 30), (_) {
      if (!mounted) return;
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      if (today != _lastTickDay) {
        final curSelected = ref.read(selectedDateProvider);
        if (curSelected.year == _lastTickDay.year &&
            curSelected.month == _lastTickDay.month &&
            curSelected.day == _lastTickDay.day) {
          ref.read(selectedDateProvider.notifier).state = today;
        }
        _lastTickDay = today;
        _selectedPhase = null;
        ref.invalidate(todayPrayerScheduleProvider);
        ref.invalidate(prayerScheduleProvider);
      }
      ref.invalidate(dayStateProvider);
      setState(() {});
    });
  }

  @override
  void dispose() {
    _uiTicker?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      Future<void>.microtask(_refreshData);
    }
  }

  Future<void> _refreshData() async {
    if (!mounted) return;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selected = ref.read(selectedDateProvider);
    final selectedDay = DateTime(selected.year, selected.month, selected.day);
    // Roll over selectedDateProvider if the app resumed across midnight.
    if (selectedDay == _lastTickDay && _lastTickDay != today) {
      ref.read(selectedDateProvider.notifier).state = today;
      setState(() => _selectedPhase = null);
    }
    _lastTickDay = today;
    ref.invalidate(todayPrayerScheduleProvider);
    ref.invalidate(prayerScheduleProvider);
    ref.invalidate(dayStateProvider);
    ref.invalidate(activitiesProvider);
  }

  PrayerTime _currentPrayerFor(
    List<PrayerTime> prayers,
    PrayerPhase currentPhase,
  ) {
    for (final prayer in prayers) {
      if (prayer.phase == currentPhase) return prayer;
    }
    return prayers.first;
  }

  PrayerTime _nextPrayerFor(
    PrayerSchedule schedule,
    PrayerPhase currentPhase,
  ) {
    final now = DateTime.now();
    if (schedule.today.isNotEmpty &&
        currentPhase == PrayerPhase.isha &&
        now.isBefore(schedule.today.first.time)) {
      return schedule.today.first;
    }
    final idx = schedule.today.indexWhere((p) => p.phase == currentPhase);
    if (idx >= 0 && idx < schedule.today.length - 1) {
      return schedule.today[idx + 1];
    }
    return schedule.tomorrowFajr;
  }

  void _showAddActivitySheet({
    PrayerPhase? initialPhase,
    bool isIndependent = false,
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 18,
  }) {
    AddActivitySheet.open(
      context,
      initialPhase: isIndependent ? null : initialPhase,
      isIndependentInitial: isIndependent,
      sourceContext: sourceContext,
      sourceColor: sourceColor ?? Theme.of(context).scaffoldBackgroundColor,
      sourceRadius: sourceRadius,
      onSave: (activity) async {
        await ref.read(activitiesProvider.notifier).addActivity(activity);
        lightSuccessHaptic();
        if (mounted) {
          final sel = ref.read(selectedDateProvider);
          final now = DateTime.now();
          final isToday = sel.year == now.year &&
              sel.month == now.month &&
              sel.day == now.day;
          final prefix = isToday
              ? AppLocalizations.of(context).homeActivityAdded
              : AppLocalizations.of(context).homeActivityAddedForDay(
                  DateFormat(
                    'd MMMM',
                    Localizations.localeOf(context).toLanguageTag(),
                  ).format(sel),
                );
          appSnack(context, '$prefix — ${MotivationQuotes.randomLine()}');
        }
        return true;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheduleAsync = ref.watch(prayerScheduleProvider);
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final allActivities =
        ref.watch(activitiesProvider).valueOrNull ?? const <ActivityItem>[];
    final activities = allActivities
        .where((a) => settings.isProjectVisibleOnHome(a.projectName))
        .toList(growable: false);
    final dayState = ref.watch(dayStateProvider);
    final selectedDate = ref.watch(selectedDateProvider);
    final todayStr = DateFormat('yyyy-MM-dd').format(selectedDate);
    final nowStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final activePhase = _selectedPhase ?? dayState.currentPrayerPhase;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: scheduleAsync.when(
          skipLoadingOnReload: true,
          loading: () {
            if (scheduleAsync.hasValue) {
              return _buildBody(
                schedule: scheduleAsync.value!,
                activities: activities,
                dayState: dayState,
                selectedDate: selectedDate,
                todayStr: todayStr,
                nowStr: nowStr,
                activePhase: activePhase,
                theme: theme,
                isDark: isDark,
              );
            }
            return const Center(child: CircularProgressIndicator());
          },
          error: (error, _) => AppErrorView(
            error: error,
            onRetry: () => ref.invalidate(prayerScheduleProvider),
          ),
          data: (schedule) => _buildBody(
            schedule: schedule,
            activities: activities,
            dayState: dayState,
            selectedDate: selectedDate,
            todayStr: todayStr,
            nowStr: nowStr,
            activePhase: activePhase,
            theme: theme,
            isDark: isDark,
          ),
        ),
      ),
    );
  }

  Widget _buildBody({
    required PrayerSchedule schedule,
    required List<ActivityItem> activities,
    required DayState dayState,
    required DateTime selectedDate,
    required String todayStr,
    required String nowStr,
    required PrayerPhase activePhase,
    required ThemeData theme,
    required bool isDark,
  }) {
    final prayers = schedule.today;
    if (prayers.isEmpty) {
      return Center(
        child: Text(AppLocalizations.of(context).homeNoPrayerData),
      );
    }

    final currentPrayer =
        _currentPrayerFor(prayers, dayState.currentPrayerPhase);
    final nextPrayer = _nextPrayerFor(schedule, dayState.currentPrayerPhase);
    final isWideTablet =
        MediaQuery.sizeOf(context).width >= ResponsiveBreakpoints.splitHome;
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;

    final datePill = HomeDatePill(
      selectedDate: selectedDate,
      showHijriDate: settings.showHijriDate,
      numeralSystem: settings.numeralSystem,
      onPreviousDay: () {
        ref.read(selectedDateProvider.notifier).state = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day - 1,
        );
      },
      onNextDay: () {
        ref.read(selectedDateProvider.notifier).state = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day + 1,
        );
      },
      onReturnToToday: () {
        ref.read(selectedDateProvider.notifier).state = DateTime.now();
      },
      onPickDate: (anchorCtx) {
        showArabicDatePopover(
          anchorCtx,
          initialDate: selectedDate,
          onSelected: (date) {
            ref.read(selectedDateProvider.notifier).state = date;
          },
        );
      },
    );

    final actionPill = _HomeUnifiedActionPill(
      aiLabel: AppLocalizations.of(context).homeHeaderAiLabel,
      aiTooltip: AppLocalizations.of(context).settingsAiTitle,
      statsLabel: AppLocalizations.of(context).statsTitle,
      onOpenAi: (aiBtnCtx) {
        HapticFeedback.lightImpact();
        AiChatScreen.open(
          context,
          sourceContext: aiBtnCtx,
          sourceColor: isDark
              ? const Color(0xFF1D1B38)
              : const Color(0xFF5856D6).withValues(alpha: 0.14),
        );
      },
      onOpenStats: (statsBtnCtx) {
        HapticFeedback.lightImpact();
        StatsScreen.open(
          context,
          sourceContext: statsBtnCtx,
          sourceColor: isDark
              ? const Color(0xFF152036)
              : const Color(0xFF007AFF).withValues(alpha: 0.14),
        );
      },
    );

    final appTitleWidget = GestureDetector(
      onTap: () {
        ref.read(selectedDateProvider.notifier).state = DateTime.now();
      },
      child: Text(
        AppTypography.kashidaDisplay(
          AppLocalizations.of(context).appTitle,
          fontFamily: settings.fontFamily,
          locale: Localizations.localeOf(context),
        ),
        semanticsLabel: AppLocalizations.of(context).appTitle,
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
        ),
      ),
    );

    final showQuote = settings.showHomeQuoteBanner;
    final quoteWidget = showQuote
        ? Padding(
            padding: const EdgeInsets.only(top: 10),
            child: _HomeQuoteBanner(
              quote: MotivationQuotes.resolveForSettings(
                settings,
                seed: todayStr,
              ),
            ),
          )
        : const SizedBox.shrink();
    final prayerHero = HomePrayerHeroCard(
      schedule: schedule,
      currentPrayer: currentPrayer,
      nextPrayer: nextPrayer,
      currentPhase: dayState.currentPrayerPhase,
      selectedPhase: activePhase,
      activities: activities,
      selectedDate: selectedDate,
      todayStr: todayStr,
      onSelectPhase: (phase) {
        setState(() => _selectedPhase = phase);
      },
    );
    final phaseSection = HomePhaseActivitiesSection(
      ref: ref,
      activities: activities,
      selectedDate: selectedDate,
      todayStr: todayStr,
      selectedPhase: activePhase,
      onAddForPhase: (phase) => _showAddActivitySheet(initialPhase: phase),
    );
    final independentSection = HomeIndependentActivitiesSection(
      ref: ref,
      activities: activities,
      selectedDate: selectedDate,
      todayStr: todayStr,
      onAddIndependent: () => _showAddActivitySheet(isIndependent: true),
    );
    final brainDumpBar = Builder(
      builder: (barCtx) => _HomeBrainDumpBar(
        pendingCount: ref.watch(brainDumpProvider).length,
        onTapCapture: () {
          HapticFeedback.lightImpact();
          BrainDumpSheet.open(
            context,
            initialTab: 0,
            sourceContext: barCtx,
            sourceColor: const Color(0xFF5856D6),
          );
        },
        onTapInbox: () {
          HapticFeedback.lightImpact();
          BrainDumpSheet.open(
            context,
            initialTab: 1,
            sourceContext: barCtx,
            sourceColor: const Color(0xFF5856D6),
          );
        },
      ),
    );

    final dividerColor =
        theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.06);

    if (isWideTablet) {
      final settings =
          ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
      final dailyQuote =
          MotivationQuotes.resolveForSettings(settings, seed: todayStr);
      final l10n = AppLocalizations.of(context);

      return Column(
        children: [
          // Unified single top bar aligned with the split panes below
          Container(
            color: theme.scaffoldBackgroundColor,
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: 72,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1040),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Row(
                        children: [
                          appTitleWidget,
                          const Spacer(),
                          datePill,
                          const Spacer(),
                          actionPill,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(height: 0.6, color: dividerColor),
          // True independent Split-Pane: pinned prayer pane + scrollable tasks pane
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1040),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: 390,
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 128),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              prayerHero,
                              const SizedBox(height: 14),
                              _TabletQuoteCard(
                                quote: dailyQuote,
                                motto: l10n.widgetReflectionMotto,
                              ),
                              const SizedBox(height: 14),
                              _TabletQuickShortcutsRow(
                                focusTitle: l10n.widgetHeroStartFocus,
                                focusSubtitle: l10n.focusModeRibat,
                                reflectionTitle: l10n.widgetReflectionWrite,
                                reflectionSubtitle: l10n.navReflections,
                                onStartFocus: () {
                                  HapticFeedback.selectionClick();
                                  widget.onSwitchTab?.call(1);
                                },
                                onWriteReflection: () {
                                  HapticFeedback.lightImpact();
                                  widget.onSwitchTab?.call(3);
                                  WidgetsBinding.instance
                                      .addPostFrameCallback((_) {
                                    if (!mounted) return;
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) =>
                                            const ReflectionEditorScreen(),
                                      ),
                                    );
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Container(width: 0.6, color: dividerColor),
                      const SizedBox(width: 24),
                      Expanded(
                        child: ListView(
                          physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics(),
                          ),
                          padding: const EdgeInsets.fromLTRB(0, 20, 0, 132),
                          children: [
                            phaseSection,
                            independentSection,
                            const SizedBox(height: 16),
                            brainDumpBar,
                            const SizedBox(height: 14),
                            _TabletActiveProjectCard(
                              activities: activities,
                              todayStr: todayStr,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                widget.onSwitchTab?.call(0);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        SliverAppBar(
          pinned: true,
          stretch: true,
          expandedHeight: 90,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: theme.scaffoldBackgroundColor,
          actions: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 16),
              child: actionPill,
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsetsDirectional.only(
              start: 20,
              bottom: 14,
              end: 184,
            ),
            centerTitle: false,
            title: appTitleWidget,
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.6),
            child: Container(height: 0.6, color: dividerColor),
          ),
        ),
        SliverToBoxAdapter(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxContentWidth =
                  constraints.maxWidth > 580 ? 580.0 : constraints.maxWidth;
              return Center(
                child: SizedBox(
                  width: maxContentWidth,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 132),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        datePill,
                        quoteWidget,
                        const SizedBox(height: 12),
                        prayerHero,
                        const SizedBox(height: 18),
                        phaseSection,
                        independentSection,
                        const SizedBox(height: 16),
                        brainDumpBar,
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TabletActiveProjectCard extends StatelessWidget {
  const _TabletActiveProjectCard({
    required this.activities,
    required this.todayStr,
    required this.onTap,
  });

  final List<ActivityItem> activities;
  final String todayStr;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
    const accent = Color(0xFF007AFF);

    final grouped = <String, List<ActivityItem>>{};
    for (final a in activities) {
      final p = a.projectName?.trim() ?? '';
      if (p.isEmpty) continue;
      grouped.putIfAbsent(p, () => <ActivityItem>[]).add(a);
    }

    String title = l10n.widgetProjectEmptyTitle;
    String subtitle = l10n.widgetProjectEmptySub;
    double? progress;
    if (grouped.isNotEmpty) {
      final sorted = grouped.entries.toList()
        ..sort((a, b) => b.value.length.compareTo(a.value.length));
      final pick = sorted.first;
      final total = pick.value.length;
      final done = pick.value.where((a) => a.isDoneOn(todayStr)).length;
      title = pick.key;
      subtitle = '$done / $total';
      progress = total == 0 ? 0.0 : (done / total).clamp(0.0, 1.0);
    }

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: theme.colorScheme.onSurface
                  .withValues(alpha: isDark ? 0.08 : 0.07),
              width: 0.7,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const SquircleIconBadge(
                    icon: Icons.folder_rounded,
                    color: accent,
                    size: 38,
                    iconSize: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 11.5,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.58),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      grouped.isEmpty
                          ? l10n.navProjects
                          : l10n.widgetProjectContinue,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: accent,
                      ),
                    ),
                  ),
                ],
              ),
              if (progress != null) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: accent.withValues(alpha: 0.12),
                    valueColor: const AlwaysStoppedAnimation<Color>(accent),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TabletQuoteCard extends StatelessWidget {
  const _TabletQuoteCard({
    required this.quote,
    required this.motto,
  });

  final String quote;
  final String motto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: primary.withValues(alpha: isDark ? 0.22 : 0.14),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.22 : 0.03),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const SquircleIconBadge(
                icon: Icons.format_quote_rounded,
                color: Color(0xFF1F6F4A),
                size: 30,
                iconSize: 17,
              ),
              const SizedBox(width: 10),
              Text(
                motto,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: primary.withValues(alpha: isDark ? 0.90 : 0.82),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            quote,
            style: theme.textTheme.bodyMedium?.copyWith(
              height: 1.55,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.86),
            ),
          ),
        ],
      ),
    );
  }
}

class _TabletQuickShortcutsRow extends StatelessWidget {
  const _TabletQuickShortcutsRow({
    required this.focusTitle,
    required this.focusSubtitle,
    required this.reflectionTitle,
    required this.reflectionSubtitle,
    required this.onStartFocus,
    required this.onWriteReflection,
  });

  final String focusTitle;
  final String focusSubtitle;
  final String reflectionTitle;
  final String reflectionSubtitle;
  final VoidCallback onStartFocus;
  final VoidCallback onWriteReflection;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _TabletShortcutTile(
            icon: Icons.center_focus_strong_rounded,
            color: const Color(0xFFFF9500),
            title: focusTitle,
            subtitle: focusSubtitle,
            onTap: onStartFocus,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _TabletShortcutTile(
            icon: Icons.edit_note_rounded,
            color: const Color(0xFF5856D6),
            title: reflectionTitle,
            subtitle: reflectionSubtitle,
            onTap: onWriteReflection,
          ),
        ),
      ],
    );
  }
}

class _TabletShortcutTile extends StatelessWidget {
  const _TabletShortcutTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: theme.colorScheme.onSurface
                  .withValues(alpha: isDark ? 0.08 : 0.07),
              width: 0.7,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SquircleIconBadge(
                icon: icon,
                color: color,
                size: 36,
                iconSize: 19,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.56),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HomeQuoteBanner extends StatelessWidget {
  const _HomeQuoteBanner({required this.quote});

  final String quote;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: isDark ? 0.14 : 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: primary.withValues(alpha: 0.16),
          width: 0.7,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.format_quote_rounded, size: 18, color: primary),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              quote,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.4,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.86),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeUnifiedActionPill extends StatelessWidget {
  const _HomeUnifiedActionPill({
    required this.aiLabel,
    required this.aiTooltip,
    required this.statsLabel,
    required this.onOpenAi,
    required this.onOpenStats,
  });

  final String aiLabel;
  final String aiTooltip;
  final String statsLabel;
  final void Function(BuildContext sourceContext) onOpenAi;
  final void Function(BuildContext sourceContext) onOpenStats;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bg = isDark
        ? const Color(0xFF152036)
        : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.68);
    final borderColor =
        theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.10 : 0.06);

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 0.7),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Builder(
            builder: (aiCtx) => Tooltip(
              message: aiTooltip,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onOpenAi(aiCtx),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 16,
                          color: Color(0xFF5856D6),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          aiLabel,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF5856D6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Container(
            width: 0.7,
            height: 18,
            color: borderColor,
          ),
          Builder(
            builder: (statsCtx) => Tooltip(
              message: statsLabel,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onOpenStats(statsCtx),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.insights_rounded,
                          size: 16,
                          color: Color(0xFF007AFF),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          statsLabel,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF007AFF),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeBrainDumpBar extends StatelessWidget {
  const _HomeBrainDumpBar({
    required this.pendingCount,
    required this.onTapCapture,
    required this.onTapInbox,
  });

  final int pendingCount;
  final VoidCallback onTapCapture;
  final VoidCallback onTapInbox;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    const accent = Color(0xFF5856D6);
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF152036) : Colors.white);

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colorScheme.onSurface.withValues(alpha: isDark ? 0.09 : 0.07),
          width: 0.7,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTapCapture,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.psychology_alt_rounded,
                    size: 20,
                    color: accent,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context).brainDumpTitle,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        pendingCount > 0
                            ? '${AppLocalizations.of(context).brainDumpInbox} ($pendingCount)'
                            : AppLocalizations.of(context).brainDumpSubtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 11.5,
                          color: colorScheme.onSurface.withValues(alpha: 0.58),
                        ),
                      ),
                    ],
                  ),
                ),
                if (pendingCount > 0) ...[
                  Material(
                    color: accent.withValues(alpha: 0.13),
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: onTapInbox,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        child: Text(
                          '${AppLocalizations.of(context).brainDumpInbox} ($pendingCount)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: accent,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
                Material(
                  color: colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: onTapCapture,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      child: Text(
                        AppLocalizations.of(context).brainDumpAction,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: colorScheme.primary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
