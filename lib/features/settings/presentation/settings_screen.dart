import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers.dart';
import '../../../core/app_startup.dart';
import '../../../core/security/app_security.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../../services/cloud_sync_service.dart';
import '../../ai_assistant/presentation/ai_settings_page.dart';
import 'pages/about_app_screen.dart';
import 'pages/appearance_settings_page.dart';
import 'pages/home_projects_visibility_page.dart';
import 'pages/language_settings_page.dart';
import 'pages/notifications_timing_settings_page.dart';
import 'pages/prayer_location_settings_page.dart';
import 'pages/quotes_settings_page.dart';
import 'pages/sync_backup_settings_page.dart';
import 'widgets/app_lock_sheet.dart';
import 'widgets/settings_ui_components.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key, this.openManualLocationCard = false});

  /// Optional shortcut to open Prayer & Location settings immediately.
  final bool openManualLocationCard;

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _introController;
  final _lockTileKey = GlobalKey();
  bool _hasPin = AppSecurity.hasPinSet();

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 340),
    )..forward();

    if (widget.openManualLocationCard) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _pushPage(const PrayerLocationSettingsPage());
      });
    }
  }

  @override
  void dispose() {
    _introController.dispose();
    super.dispose();
  }

  void _pushPage(Widget page) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(builder: (_) => page),
    );
  }

  String _homeProjectsSummary(AppLocalizations l10n, AppSettings settings) {
    final projects = ref.watch(projectsProvider).valueOrNull ?? const [];
    if (projects.isEmpty) {
      return settings.showProjectTasksOnHome
          ? l10n.settingsHomeProjectsStatusShown
          : l10n.settingsHomeProjectsStatusHidden;
    }
    final shownCount =
        projects.where((p) => settings.isProjectVisibleOnHome(p.name)).length;
    if (shownCount == 0) return l10n.settingsHomeProjectsStatusHidden;
    if (shownCount == projects.length) {
      return l10n.settingsHomeProjectsStatusShown;
    }
    return l10n.settingsHomeProjectsStatusCustom(shownCount, projects.length);
  }

  String _locationSummary(AppLocalizations l10n, AppSettings settings) {
    final loc = settings.prayerLocationMode == PrayerLocationMode.manual
        ? (settings.manualLocationLabel ?? l10n.locationManual)
        : l10n.locationAutoGps;
    return '$loc • ${prayerMethodShortLabel(settings.prayerMethod, l10n)}';
  }

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          FrostedSettingsSliverAppBar(
            title: AppTypography.kashidaDisplay(
              l10n.settingsTitle,
              fontFamily: settings.fontFamily,
              locale: Localizations.localeOf(context),
            ),
            semanticsLabel: l10n.settingsTitle,
            large: true,
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 6),
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.0,
                  child: _AccountHeaderCard(
                    onTap: () => _pushPage(const SyncBackupSettingsPage()),
                  ),
                ),
                // 1. Personalization & Appearance
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.10,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SettingsSectionHeader(
                        title: l10n.settingsSectionPersonalization,
                      ),
                      SettingsGroupCard(
                        dividerIndent: 16,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: AnimatedSegmentedControl<AppThemeMode>(
                              options: [
                                SegmentOption(
                                  value: AppThemeMode.light,
                                  label: l10n.settingsThemeLight,
                                  icon: Icons.light_mode_rounded,
                                ),
                                SegmentOption(
                                  value: AppThemeMode.dark,
                                  label: l10n.settingsThemeDark,
                                  icon: Icons.dark_mode_rounded,
                                ),
                                SegmentOption(
                                  value: AppThemeMode.system,
                                  label: l10n.settingsThemeSystem,
                                  icon: Icons.brightness_auto_rounded,
                                ),
                              ],
                              selected: settings.themeMode,
                              onChanged: (mode) async {
                                await ref
                                    .read(settingsProvider.notifier)
                                    .updateSettings(
                                      settings.copyWith(themeMode: mode),
                                    );
                              },
                            ),
                          ),
                          SettingsNavTile(
                            icon: Icons.translate_rounded,
                            iconColor: const Color(0xFF0A84FF),
                            title: l10n.settingsLanguageLabel,
                            subtitle: settings.language == AppLanguage.system
                                ? l10n.settingsLanguageSystem
                                : settings.language.nativeLabel,
                            onTap: () =>
                                _pushPage(const LanguageSettingsPage()),
                          ),
                          SettingsNavTile(
                            icon: Icons.text_fields_rounded,
                            iconColor: const Color(0xFF5E5CE6),
                            title: l10n.settingsAppearanceTitle,
                            subtitle:
                                '${settings.fontFamily == AppFontFamily.custom ? (settings.customFontName ?? l10n.fontCustom) : settings.fontFamily.arabicLabel} • ${settings.numeralSystem.arabicLabel}',
                            onTap: () =>
                                _pushPage(const AppearanceSettingsPage()),
                          ),
                          SettingsNavTile(
                            icon: Icons.format_quote_rounded,
                            iconColor: const Color(0xFFD4AF37),
                            title: l10n.settingsQuotesTitle,
                            subtitle: settings.quoteDisplayMode ==
                                    QuoteDisplayMode.pinned
                                ? (settings.pinnedQuote ??
                                    l10n.settingsQuotesSubtitle)
                                : l10n.settingsQuotesSubtitle,
                            onTap: () => _pushPage(const QuotesSettingsPage()),
                          ),
                          SettingsNavTile(
                            icon: settings.showProjectTasksOnHome
                                ? Icons.visibility_rounded
                                : Icons.visibility_off_rounded,
                            iconColor: const Color(0xFF00A86B),
                            title: l10n.settingsHomeProjectsTitle,
                            subtitle: l10n.settingsHomeProjectsSubtitle,
                            trailingWidget: SettingsStatusPill(
                              label: _homeProjectsSummary(l10n, settings),
                              color: _homeProjectsSummary(l10n, settings) ==
                                      l10n.settingsHomeProjectsStatusHidden
                                  ? theme.colorScheme.onSurface
                                      .withValues(alpha: 0.45)
                                  : const Color(0xFF34C759),
                            ),
                            onTap: () =>
                                _pushPage(const HomeProjectsVisibilityPage()),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 2. Prayer & Alerts
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SettingsSectionHeader(title: l10n.settingsSectionPrayer),
                      SettingsGroupCard(
                        children: [
                          SettingsNavTile(
                            icon: Icons.mosque_rounded,
                            iconColor: const Color(0xFF1F6F4A),
                            title: l10n.settingsPrayerLocationTitle,
                            subtitle: _locationSummary(l10n, settings),
                            onTap: () =>
                                _pushPage(const PrayerLocationSettingsPage()),
                          ),
                          SettingsNavTile(
                            icon: Icons.notifications_active_rounded,
                            iconColor: const Color(0xFFFF3B30),
                            title: l10n.settingsNotificationsTitle,
                            subtitle: l10n.settingsNotificationsSubtitle,
                            trailingWidget: SettingsStatusPill(
                              label: settings.notificationsEnabled
                                  ? l10n.statusEnabled
                                  : l10n.statusDisabled,
                              color: settings.notificationsEnabled
                                  ? const Color(0xFF34C759)
                                  : theme.colorScheme.onSurface
                                      .withValues(alpha: 0.45),
                            ),
                            onTap: () => _pushPage(
                              const NotificationsTimingSettingsPage(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 3. AI Assistant (own dedicated category!)
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.30,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SettingsSectionHeader(title: l10n.settingsSectionAi),
                      SettingsGroupCard(
                        children: [
                          SettingsNavTile(
                            icon: Icons.auto_awesome_rounded,
                            iconColor: const Color(0xFF7C3AED),
                            title: l10n.settingsAiTitle,
                            subtitle: l10n.settingsAiSubtitle,
                            onTap: () => _pushPage(const AiSettingsPage()),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 4. Data & Security
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.40,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SettingsSectionHeader(
                        title: l10n.settingsSectionDataSecurity,
                      ),
                      SettingsGroupCard(
                        children: [
                          SettingsNavTile(
                            icon: Icons.cloud_sync_rounded,
                            iconColor: const Color(0xFF007AFF),
                            title: l10n.settingsSyncTitle,
                            subtitle: l10n.settingsSyncSubtitle,
                            onTap: () =>
                                _pushPage(const SyncBackupSettingsPage()),
                          ),
                          KeyedSubtree(
                            key: _lockTileKey,
                            child: SettingsNavTile(
                              icon: Icons.lock_rounded,
                              iconColor: const Color(0xFF5856D6),
                              title: l10n.settingsAppLockTitle,
                              subtitle: l10n.settingsAppLockSubtitle,
                              trailingWidget: SettingsStatusPill(
                                label: _hasPin
                                    ? l10n.statusActive
                                    : l10n.statusInactive,
                                color: _hasPin
                                    ? const Color(0xFF34C759)
                                    : theme.colorScheme.onSurface
                                        .withValues(alpha: 0.45),
                              ),
                              onTap: () async {
                                await showAppLockSheet(
                                  context,
                                  anchorKey: _lockTileKey,
                                );
                                if (mounted) {
                                  setState(
                                    () => _hasPin = AppSecurity.hasPinSet(),
                                  );
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // 5. About
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.50,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SettingsSectionHeader(title: l10n.settingsSectionAbout),
                      SettingsGroupCard(
                        children: [
                          SettingsNavTile(
                            icon: Icons.info_rounded,
                            iconColor: const Color(0xFF8E8E93),
                            title: l10n.settingsAboutTitle,
                            subtitle: l10n.settingsAboutSubtitle,
                            onTap: () => _pushPage(const AboutAppScreen()),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountHeaderCard extends StatelessWidget {
  const _AccountHeaderCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<User?>(
      stream: CloudSyncService.authStateChanges,
      builder: (context, snapshot) {
        final user = snapshot.data;
        final signedIn = user != null;
        return SettingsGroupCard(
          dividerIndent: 16,
          children: [
            PressableScale(
              onTap: onTap,
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: signedIn
                                ? [
                                    theme.colorScheme.primary,
                                    Color.lerp(
                                          theme.colorScheme.primary,
                                          Colors.black,
                                          0.2,
                                        ) ??
                                        theme.colorScheme.primary,
                                  ]
                                : [
                                    const Color(0xFF007AFF),
                                    const Color(0xFF0051B5),
                                  ],
                          ),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: (signedIn
                                      ? theme.colorScheme.primary
                                      : const Color(0xFF007AFF))
                                  .withValues(alpha: 0.25),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          signedIn
                              ? Icons.cloud_done_rounded
                              : Icons.person_outline_rounded,
                          color: Colors.white,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              signedIn
                                  ? (user.displayName ??
                                      AppLocalizations.of(context)
                                          .accountGoogle)
                                  : AppLocalizations.of(context)
                                      .settingsLocalBackupLabel,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              signedIn
                                  ? (user.email ??
                                      AppLocalizations.of(context)
                                          .accountCloudConnected)
                                  : AppStartup.isFirebaseReady
                                      ? AppLocalizations.of(context)
                                          .accountTapToConnect
                                      : AppLocalizations.of(context)
                                          .settingsLocalBackupHint,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.chevron_left_rounded,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.45),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StaggeredEntrance extends StatelessWidget {
  const _StaggeredEntrance({
    required this.controller,
    required this.intervalStart,
    required this.child,
  });

  final AnimationController controller;
  final double intervalStart;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final end = (intervalStart + 0.5).clamp(0.0, 1.0);
    final anim = CurvedAnimation(
      parent: controller,
      curve: Interval(intervalStart, end, curve: Curves.easeOutCubic),
    );
    return FadeTransition(
      opacity: anim,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.04),
          end: Offset.zero,
        ).animate(anim),
        child: child,
      ),
    );
  }
}
