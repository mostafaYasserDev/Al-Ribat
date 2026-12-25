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
import 'pages/personalization_hub_page.dart';
import 'pages/prayer_alerts_hub_page.dart';
import 'pages/prayer_location_settings_page.dart';
import 'pages/support_app_screen.dart';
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _AccountHeaderCard(
                        onTap: () => _pushPage(const SyncBackupSettingsPage()),
                      ),
                      _AttachedSupportRibbon(
                        onTap: () => _pushPage(const SupportAppScreen()),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.10,
                  child: SettingsGroupCard(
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
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.22,
                  child: SettingsGroupCard(
                    children: [
                      SettingsNavTile(
                        icon: Icons.palette_rounded,
                        iconColor: const Color(0xFF5E5CE6),
                        title: l10n.settingsSectionPersonalization,
                        subtitle: l10n.settingsHubPersonalizationSub,
                        onTap: () => _pushPage(const PersonalizationHubPage()),
                      ),
                      SettingsNavTile(
                        icon: Icons.mosque_rounded,
                        iconColor: const Color(0xFF1F6F4A),
                        title: l10n.settingsSectionPrayer,
                        subtitle: l10n.settingsHubPrayerAlertsSub,
                        onTap: () => _pushPage(const PrayerAlertsHubPage()),
                      ),
                      SettingsNavTile(
                        icon: Icons.auto_awesome_rounded,
                        iconColor: const Color(0xFF7C3AED),
                        title: l10n.settingsAiTitle,
                        subtitle: l10n.settingsAiSubtitle,
                        onTap: () => _pushPage(const AiSettingsPage()),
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
                ),
                const SizedBox(height: 14),
                _StaggeredEntrance(
                  controller: _introController,
                  intervalStart: 0.36,
                  child: SettingsGroupCard(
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
            Material(
              color: Colors.transparent,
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

/// Subtle flowing ribbon visually emerging from beneath [_AccountHeaderCard].
class _AttachedSupportRibbon extends StatelessWidget {
  const _AttachedSupportRibbon({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    const rose = Color(0xFFD95370);
    final primary = theme.colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 26),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(18),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerStart,
                end: AlignmentDirectional.centerEnd,
                colors: isDark
                    ? [
                        rose.withValues(alpha: 0.16),
                        primary.withValues(alpha: 0.14),
                      ]
                    : [
                        rose.withValues(alpha: 0.09),
                        primary.withValues(alpha: 0.08),
                      ],
              ),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(18),
              ),
              border: Border.all(
                color: rose.withValues(alpha: isDark ? 0.24 : 0.16),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.favorite_rounded,
                  size: 17,
                  color: rose.withValues(alpha: isDark ? 0.95 : 0.88),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.supportRibbonTitle,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      Text(
                        l10n.supportRibbonSub,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.68),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.45),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
