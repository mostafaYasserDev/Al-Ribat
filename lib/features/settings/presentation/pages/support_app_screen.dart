import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/settings/domain/support_links.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../widgets/settings_ui_components.dart';

/// Voluntary support screen (Option A — Google Play-safe Web Hub).
///
/// Emphasizes that Al-Ribat is 100% free and ad-free, offers meaningful free
/// ways to help, and routes voluntary monetary contributions cleanly to the
/// official donation hub at `https://mostafayasser.online/donation/`.
class SupportAppScreen extends StatelessWidget {
  const SupportAppScreen({super.key});

  Future<void> _openUrl(
    BuildContext context,
    String url,
    String errorMessage,
  ) async {
    HapticFeedback.selectionClick();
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
        appSnack(context, errorMessage);
      }
    }
  }

  Future<void> _copyText(
    BuildContext context,
    String text,
    String feedback,
  ) async {
    HapticFeedback.selectionClick();
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      appSnack(context, feedback);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    const rose = Color(0xFFD95370);
    final primary = theme.colorScheme.primary;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            FrostedSettingsSliverAppBar(
              title: l10n.supportScreenTitle,
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Hero gratitude card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(AppDesignTokens.radiusCard),
                      gradient: LinearGradient(
                        begin: AlignmentDirectional.topStart,
                        end: AlignmentDirectional.bottomEnd,
                        colors: isDark
                            ? [
                                primary.withValues(alpha: 0.24),
                                rose.withValues(alpha: 0.14),
                              ]
                            : [
                                primary.withValues(alpha: 0.11),
                                rose.withValues(alpha: 0.08),
                              ],
                      ),
                      border: Border.all(
                        color: primary.withValues(alpha: isDark ? 0.28 : 0.16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const SquircleIconBadge(
                              icon: Icons.favorite_rounded,
                              color: rose,
                              size: 46,
                              iconSize: 24,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.supportHeroTitle,
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    l10n.supportHeroBadge,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: primary,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          l10n.supportHeroBody,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.55,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.86),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SoftActionButton(
                          label: l10n.supportOpenHubButton,
                          icon: Icons.volunteer_activism_rounded,
                          color: primary,
                          height: 48,
                          onTap: () => _openUrl(
                            context,
                            SupportLinks.donationHubUrl,
                            l10n.aboutLinkOpenErr,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.supportHubMethodsNote,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.62),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  SettingsSectionHeader(title: l10n.supportFreeWaysHeader),
                  SettingsGroupCard(
                    children: [
                      SettingsNavTile(
                        icon: Icons.share_rounded,
                        iconColor: const Color(0xFF007AFF),
                        title: l10n.supportShareTitle,
                        subtitle: l10n.supportShareSub,
                        onTap: () => _copyText(
                          context,
                          SupportLinks.websiteUrl,
                          l10n.supportLinkCopied,
                        ),
                      ),
                      SettingsNavTile(
                        icon: Icons.feedback_outlined,
                        iconColor: const Color(0xFF1F7A52),
                        title: l10n.supportFeedbackTitle,
                        subtitle: l10n.supportFeedbackSub,
                        onTap: () => _openUrl(
                          context,
                          SupportLinks.feedbackUrl,
                          l10n.aboutLinkOpenErr,
                        ),
                      ),
                      SettingsNavTile(
                        icon: Icons.add_circle_outline_rounded,
                        iconColor: const Color(0xFFFF9500),
                        title: l10n.supportSuggestMethodTitle,
                        subtitle: l10n.supportSuggestMethodSub,
                        onTap: () => _openUrl(
                          context,
                          SupportLinks.suggestMethodUrl,
                          l10n.aboutLinkOpenErr,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      l10n.supportClosingNote,
                      style: theme.textTheme.bodySmall?.copyWith(
                        height: 1.5,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.58),
                      ),
                      textAlign: TextAlign.center,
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
