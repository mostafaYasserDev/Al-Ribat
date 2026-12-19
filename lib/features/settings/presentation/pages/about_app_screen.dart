import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/ui_feedback.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../widgets/settings_ui_components.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  static const _appVersion = '2.1.0';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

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
                    l10n.aboutAppName,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.aboutTagline,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color:
                          theme.colorScheme.onSurface.withValues(alpha: 0.65),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: SettingsStatusPill(
                      label: l10n.aboutVersion(_appVersion),
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  SettingsSectionHeader(title: l10n.aboutConceptHeader),
                  SettingsGroupCard(
                    dividerIndent: 16,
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
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          l10n.aboutFeaturesList,
                          style: const TextStyle(height: 1.65),
                        ),
                      ),
                    ],
                  ),
                  SettingsSectionHeader(title: l10n.aboutSupportHeader),
                  SettingsGroupCard(
                    children: [
                      SettingsNavTile(
                        icon: Icons.feedback_outlined,
                        iconColor: const Color(0xFF007AFF),
                        title: l10n.aboutFeedbackTitle,
                        subtitle: l10n.aboutFeedbackSub,
                        onTap: () async {
                          final uri =
                              Uri.parse('https://forms.gle/HSGemvnVdrfsNxWM8');
                          try {
                            final launched = await launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );
                            if (!launched && context.mounted) {
                              appSnack(context, l10n.aboutFeedbackOpenErr);
                            }
                          } catch (_) {
                            if (context.mounted) {
                              appSnack(context, l10n.aboutLinkOpenErr);
                            }
                          }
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
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.aboutPrivacyTitle)),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              l10n.aboutPrivacyHeading,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(l10n.aboutPrivacyBody),
          ],
        ),
      ),
    );
  }
}

class TermsOfUseScreen extends StatelessWidget {
  const TermsOfUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        appBar: AppBar(title: Text(l10n.aboutTermsTitle)),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              l10n.aboutTermsTitle,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(l10n.aboutTermsBody),
          ],
        ),
      ),
    );
  }
}
