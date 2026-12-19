import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../widgets/settings_ui_components.dart';
import 'notifications_timing_settings_page.dart';
import 'prayer_location_settings_page.dart';

class PrayerAlertsHubPage extends ConsumerWidget {
  const PrayerAlertsHubPage({super.key});

  void _pushPage(BuildContext context, Widget page) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(builder: (_) => page),
    );
  }

  String _locationSummary(AppLocalizations l10n, AppSettings settings) {
    final loc = settings.prayerLocationMode == PrayerLocationMode.manual
        ? (settings.manualLocationLabel ?? l10n.locationManual)
        : l10n.locationAutoGps;
    return '$loc • ${prayerMethodShortLabel(settings.prayerMethod, l10n)}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
            title: l10n.settingsSectionPrayer,
          ),
          SliverPadding(
            padding: const EdgeInsets.only(top: 10, bottom: 36),
            sliver: SliverToBoxAdapter(
              child: SettingsGroupCard(
                children: [
                  SettingsNavTile(
                    icon: Icons.mosque_rounded,
                    iconColor: const Color(0xFF1F6F4A),
                    title: l10n.settingsPrayerLocationTitle,
                    subtitle: _locationSummary(l10n, settings),
                    onTap: () =>
                        _pushPage(context, const PrayerLocationSettingsPage()),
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
                          : theme.colorScheme.onSurface.withValues(alpha: 0.45),
                    ),
                    onTap: () => _pushPage(
                      context,
                      const NotificationsTimingSettingsPage(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
