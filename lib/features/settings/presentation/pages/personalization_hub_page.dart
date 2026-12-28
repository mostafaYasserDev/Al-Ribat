import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../widgets/settings_ui_components.dart';
import 'appearance_settings_page.dart';
import 'home_projects_visibility_page.dart';
import 'language_settings_page.dart';
import 'quotes_settings_page.dart';

class PersonalizationHubPage extends ConsumerWidget {
  const PersonalizationHubPage({super.key});

  void _pushPage(BuildContext context, Widget page) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(builder: (_) => page),
    );
  }

  String _homeProjectsSummary(
    WidgetRef ref,
    AppLocalizations l10n,
    AppSettings settings,
  ) {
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final homeProjectsStatus = _homeProjectsSummary(ref, l10n, settings);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          FrostedSettingsSliverAppBar(
            title: l10n.settingsSectionPersonalization,
          ),
          SliverPadding(
            padding: const EdgeInsets.only(top: 10, bottom: 36),
            sliver: SliverToBoxAdapter(
              child: SettingsGroupCard(
                children: [
                  SettingsNavTile(
                    icon: Icons.translate_rounded,
                    iconColor: const Color(0xFF0A84FF),
                    title: l10n.settingsLanguageLabel,
                    subtitle: settings.language == AppLanguage.system
                        ? l10n.settingsLanguageSystem
                        : settings.language.nativeLabel,
                    onTap: () =>
                        _pushPage(context, const LanguageSettingsPage()),
                  ),
                  SettingsNavTile(
                    icon: Icons.text_fields_rounded,
                    iconColor: const Color(0xFF5E5CE6),
                    title: l10n.settingsAppearanceTitle,
                    subtitle:
                        '${_localizedFontLabel(l10n, settings)} • ${_localizedNumeralLabel(l10n, settings.numeralSystem)}',
                    onTap: () =>
                        _pushPage(context, const AppearanceSettingsPage()),
                  ),
                  SettingsNavTile(
                    icon: Icons.format_quote_rounded,
                    iconColor: const Color(0xFFD4AF37),
                    title: l10n.settingsQuotesTitle,
                    subtitle: settings.quoteDisplayMode ==
                            QuoteDisplayMode.pinned
                        ? (settings.pinnedQuote ?? l10n.settingsQuotesSubtitle)
                        : l10n.settingsQuotesSubtitle,
                    onTap: () => _pushPage(context, const QuotesSettingsPage()),
                  ),
                  SettingsNavTile(
                    icon: settings.showProjectTasksOnHome
                        ? Icons.visibility_rounded
                        : Icons.visibility_off_rounded,
                    iconColor: const Color(0xFF00A86B),
                    title: l10n.settingsHomeProjectsTitle,
                    subtitle: l10n.settingsHomeProjectsSubtitle,
                    trailingWidget: SettingsStatusPill(
                      label: homeProjectsStatus,
                      color: homeProjectsStatus ==
                              l10n.settingsHomeProjectsStatusHidden
                          ? theme.colorScheme.onSurface.withValues(alpha: 0.45)
                          : const Color(0xFF34C759),
                    ),
                    onTap: () =>
                        _pushPage(context, const HomeProjectsVisibilityPage()),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _localizedFontLabel(AppLocalizations l10n, AppSettings settings) {
    return switch (settings.fontFamily) {
      AppFontFamily.thmanyah => l10n.fontThmanyah,
      AppFontFamily.tajawal => l10n.fontTajawal,
      AppFontFamily.cairo => l10n.fontCairo,
      AppFontFamily.ibmPlexSansArabic => l10n.fontIbmPlex,
      AppFontFamily.rubik => l10n.fontRubik,
      AppFontFamily.custom => settings.customFontName ?? l10n.fontCustom,
    };
  }

  String _localizedNumeralLabel(
    AppLocalizations l10n,
    AppNumeralSystem system,
  ) {
    return switch (system) {
      AppNumeralSystem.western => l10n.numeralsWestern,
      AppNumeralSystem.arabicIndic => l10n.numeralsArabicIndic,
    };
  }
}
