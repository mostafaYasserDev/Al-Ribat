import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/domain/support_links.dart';
import 'package:al_ribat/features/onboarding/presentation/onboarding_screen.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../../../core/ui_feedback.dart';
import '../widgets/settings_ui_components.dart';
import 'diagnostics_settings_page.dart';
import 'support_app_screen.dart';

class AboutAppScreen extends ConsumerWidget {
  const AboutAppScreen({super.key});

  static const _appVersion = '2.3.0';
  static const _feedbackUrl = 'https://mostafayasser.online/feedback/';
  static const _privacyUrl = 'https://al-ribat.pages.dev/privacy';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final fontFamily = ref.watch(settingsProvider).valueOrNull?.fontFamily ??
        AppFontFamily.thmanyah;
    final locale = Localizations.localeOf(context);

    final features = [
      (
        icon: Icons.mosque_rounded,
        color: const Color(0xFF1F7A52),
        label: l10n.aboutFeatPrayer,
      ),
      (
        icon: Icons.folder_shared_rounded,
        color: const Color(0xFF007AFF),
        label: l10n.aboutFeatProjects,
      ),
      (
        icon: Icons.timer_rounded,
        color: const Color(0xFFFF9500),
        label: l10n.aboutFeatFocus,
      ),
      (
        icon: Icons.auto_awesome_rounded,
        color: const Color(0xFF5856D6),
        label: l10n.aboutFeatAi,
      ),
      (
        icon: Icons.menu_book_rounded,
        color: const Color(0xFFAF52DE),
        label: l10n.aboutFeatReflections,
      ),
      (
        icon: Icons.translate_rounded,
        color: const Color(0xFF00A86B),
        label: l10n.aboutFeatCustomize,
      ),
    ];

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            FrostedSettingsSliverAppBar(
              title: l10n.settingsAboutTitle,
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 16),
                  Center(
                    child: Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.22),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        'assets/app_icon.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    AppTypography.kashidaDisplay(
                      l10n.aboutAppName,
                      fontFamily: fontFamily,
                      locale: locale,
                    ),
                    semanticsLabel: l10n.aboutAppName,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      l10n.aboutTagline,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.65),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: SettingsStatusPill(
                      label: l10n.aboutVersion(_appVersion),
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  SettingsSectionHeader(title: l10n.aboutConceptHeader),
                  SettingsGroupCard(
                    dividerIndent: 58,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          l10n.aboutConceptBody,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.55,
                          ),
                        ),
                      ),
                      for (final feat in features)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          child: Row(
                            children: [
                              SquircleIconBadge(
                                icon: feat.icon,
                                color: feat.color,
                                size: 32,
                                iconSize: 17,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  feat.label,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  SettingsSectionHeader(title: l10n.aboutSupportHeader),
                  SettingsGroupCard(
                    children: [
                      SettingsNavTile(
                        icon: Icons.auto_awesome_rounded,
                        iconColor: const Color(0xFF1F6F4A),
                        title: l10n.onboardingReplayTitle,
                        subtitle: l10n.onboardingReplaySub,
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute<void>(
                              fullscreenDialog: true,
                              builder: (introCtx) => OnboardingScreen(
                                isReplay: true,
                                onComplete: () => Navigator.of(introCtx).pop(),
                              ),
                            ),
                          );
                        },
                      ),
                      SettingsNavTile(
                        icon: Icons.favorite_rounded,
                        iconColor: const Color(0xFFD95370),
                        title: l10n.supportScreenTitle,
                        subtitle: l10n.supportRibbonSub,
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute<void>(
                              builder: (_) => const SupportAppScreen(),
                            ),
                          );
                        },
                      ),
                      SettingsNavTile(
                        icon: Icons.feedback_outlined,
                        iconColor: const Color(0xFF007AFF),
                        title: l10n.aboutFeedbackTitle,
                        subtitle: l10n.aboutFeedbackSub,
                        onTap: () => _openExternalUrl(
                          context,
                          SupportLinks.feedbackUrl,
                          l10n.aboutFeedbackOpenErr,
                        ),
                      ),
                      SettingsNavTile(
                        icon: Icons.bug_report_outlined,
                        iconColor: const Color(0xFF007AFF),
                        title: l10n.diagSettingsTitle,
                        subtitle: l10n.diagSettingsSub,
                        trailingWidget: SettingsStatusPill(
                          label: (ref
                                      .watch(settingsProvider)
                                      .valueOrNull
                                      ?.diagnosticLoggingEnabled ??
                                  false)
                              ? l10n.statusActive
                              : l10n.statusInactive,
                          color: (ref
                                      .watch(settingsProvider)
                                      .valueOrNull
                                      ?.diagnosticLoggingEnabled ??
                                  false)
                              ? const Color(0xFF34C759)
                              : theme.colorScheme.onSurface
                                  .withValues(alpha: 0.45),
                        ),
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute<void>(
                              builder: (_) => const DiagnosticsSettingsPage(),
                            ),
                          );
                        },
                      ),
                      SettingsNavTile(
                        icon: Icons.privacy_tip_outlined,
                        iconColor: const Color(0xFF34C759),
                        title: l10n.aboutPrivacyTitle,
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute<void>(
                              builder: (_) => const PrivacyPolicyScreen(),
                            ),
                          );
                        },
                      ),
                      SettingsNavTile(
                        icon: Icons.gavel_outlined,
                        iconColor: const Color(0xFF8E8E93),
                        title: l10n.aboutTermsTitle,
                        onTap: () {
                          Navigator.of(context).push(
                            CupertinoPageRoute<void>(
                              builder: (_) => const TermsOfUseScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> _openExternalUrl(
    BuildContext context,
    String url,
    String errorMessage,
  ) async {
    final l10n = AppLocalizations.of(context);
    final uri = Uri.parse(url);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        appSnack(context, errorMessage);
      }
    } catch (_) {
      if (context.mounted) {
        appSnack(context, l10n.aboutLinkOpenErr);
      }
    }
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const _sectionIcons = [
    (icon: Icons.phone_android_rounded, color: Color(0xFF1F7A52)),
    (icon: Icons.cloud_done_rounded, color: Color(0xFF007AFF)),
    (icon: Icons.folder_shared_rounded, color: Color(0xFF5856D6)),
    (icon: Icons.auto_awesome_rounded, color: Color(0xFFAF52DE)),
    (icon: Icons.security_rounded, color: Color(0xFFFF9500)),
    (icon: Icons.block_rounded, color: Color(0xFF34C759)),
    (icon: Icons.update_rounded, color: Color(0xFF8E8E93)),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _LegalDocumentScreen(
      title: l10n.aboutPrivacyTitle,
      heading: l10n.aboutPrivacyHeading,
      lastUpdated: l10n.aboutLastUpdated,
      body: l10n.aboutPrivacyBody,
      accentColor: const Color(0xFF34C759),
      sectionIcons: _sectionIcons,
      footerActionLabel: l10n.aboutPrivacyTitle,
      footerUrl: AboutAppScreen._privacyUrl,
    );
  }
}

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  static const _sectionIcons = [
    (icon: Icons.check_circle_outline_rounded, color: Color(0xFF1F7A52)),
    (icon: Icons.verified_user_outlined, color: Color(0xFF007AFF)),
    (icon: Icons.schedule_rounded, color: Color(0xFFFF9500)),
    (icon: Icons.groups_rounded, color: Color(0xFF5856D6)),
    (icon: Icons.auto_awesome_rounded, color: Color(0xFFAF52DE)),
    (icon: Icons.copyright_rounded, color: Color(0xFF8E8E93)),
    (icon: Icons.support_agent_rounded, color: Color(0xFF00A86B)),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _LegalDocumentScreen(
      title: l10n.aboutTermsTitle,
      heading: l10n.aboutTermsTitle,
      lastUpdated: l10n.aboutLastUpdated,
      body: l10n.aboutTermsBody,
      accentColor: const Color(0xFF007AFF),
      sectionIcons: _sectionIcons,
      footerActionLabel: l10n.aboutFeedbackTitle,
      footerUrl: AboutAppScreen._feedbackUrl,
    );
  }
}

class _LegalDocumentScreen extends StatelessWidget {
  const _LegalDocumentScreen({
    required this.title,
    required this.heading,
    required this.lastUpdated,
    required this.body,
    required this.accentColor,
    required this.sectionIcons,
    required this.footerActionLabel,
    required this.footerUrl,
  });

  final String title;
  final String heading;
  final String lastUpdated;
  final String body;
  final Color accentColor;
  final List<({IconData icon, Color color})> sectionIcons;
  final String footerActionLabel;
  final String footerUrl;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sections = body
        .split('\n\n')
        .map((block) => block.trim())
        .where((block) => block.isNotEmpty)
        .toList();

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            FrostedSettingsSliverAppBar(title: title),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  Text(
                    heading,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: SettingsStatusPill(
                      label: lastUpdated,
                      color: accentColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (var i = 0; i < sections.length; i++) ...[
                    _LegalSectionCard(
                      block: sections[i],
                      icon: i < sectionIcons.length
                          ? sectionIcons[i].icon
                          : Icons.article_outlined,
                      color: i < sectionIcons.length
                          ? sectionIcons[i].color
                          : accentColor,
                    ),
                    const SizedBox(height: 10),
                  ],
                  const SizedBox(height: 8),
                  SoftActionButton(
                    label: footerActionLabel,
                    icon: Icons.open_in_new_rounded,
                    color: accentColor,
                    height: 46,
                    onTap: () => AboutAppScreen._openExternalUrl(
                      context,
                      footerUrl,
                      AppLocalizations.of(context).aboutLinkOpenErr,
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegalSectionCard extends StatelessWidget {
  const _LegalSectionCard({
    required this.block,
    required this.icon,
    required this.color,
  });

  final String block;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final newlineIdx = block.indexOf('\n');
    final sectionTitle =
        newlineIdx >= 0 ? block.substring(0, newlineIdx).trim() : block;
    final sectionBody =
        newlineIdx >= 0 ? block.substring(newlineIdx + 1).trim() : '';

    return InsetGroupedCard(
      elevationShadow: false,
      padding: const EdgeInsets.all(14),
      borderRadius: AppDesignTokens.radiusCard,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SquircleIconBadge(
                icon: icon,
                color: color,
                size: 32,
                iconSize: 17,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  sectionTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          if (sectionBody.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              sectionBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 13.5,
                height: 1.6,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.84),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
