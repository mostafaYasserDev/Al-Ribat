import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

/// Full-page language selector with vertical Inset Grouped rows,
/// native language names, direction badges (RTL/LTR), and instant switching.
class LanguageSettingsPage extends ConsumerWidget {
  const LanguageSettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Future<void> selectLanguage(AppLanguage lang) async {
      if (settings.language == lang) return;
      HapticFeedback.selectionClick();
      await ref
          .read(settingsProvider.notifier)
          .updateSettings(settings.copyWith(language: lang));
    }

    final explicitLanguages = [
      (
        lang: AppLanguage.ar,
        title: AppLanguage.ar.nativeLabel,
        subtitle: l10n.settingsLanguageSubtitleRtl,
        badge: 'RTL',
      ),
      (
        lang: AppLanguage.en,
        title: 'English',
        subtitle: l10n.settingsLanguageSubtitleLtr,
        badge: 'LTR',
      ),
      (
        lang: AppLanguage.id,
        title: 'Bahasa Indonesia',
        subtitle: l10n.settingsLanguageSubtitleLtr,
        badge: 'LTR',
      ),
      (
        lang: AppLanguage.tr,
        title: 'Türkçe',
        subtitle: l10n.settingsLanguageSubtitleLtr,
        badge: 'LTR',
      ),
      (
        lang: AppLanguage.fr,
        title: 'Français',
        subtitle: l10n.settingsLanguageSubtitleLtr,
        badge: 'LTR',
      ),
      (
        lang: AppLanguage.ur,
        title: AppLanguage.ur.nativeLabel,
        subtitle: l10n.settingsLanguageSubtitleRtl,
        badge: 'RTL',
      ),
    ];

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          FrostedSettingsSliverAppBar(title: l10n.settingsLanguageLabel),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // System Auto Option
                StaggeredEntrance(
                  index: 0,
                  child: InsetGroupedCard(
                    child: _LanguageRow(
                      title: l10n.settingsLanguageSystem,
                      subtitle: l10n.settingsLanguageSubtitleSystem,
                      badge: 'AUTO',
                      selected: settings.language == AppLanguage.system,
                      accent: colorScheme.primary,
                      isDark: isDark,
                      onTap: () => selectLanguage(AppLanguage.system),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                // Explicit Languages List
                StaggeredEntrance(
                  index: 1,
                  child: InsetGroupedCard(
                    child: Column(
                      children: [
                        for (var i = 0; i < explicitLanguages.length; i++) ...[
                          _LanguageRow(
                            title: explicitLanguages[i].title,
                            subtitle: explicitLanguages[i].subtitle,
                            badge: explicitLanguages[i].badge,
                            selected:
                                settings.language == explicitLanguages[i].lang,
                            accent: colorScheme.primary,
                            isDark: isDark,
                            onTap: () =>
                                selectLanguage(explicitLanguages[i].lang),
                          ),
                          if (i < explicitLanguages.length - 1)
                            Divider(
                              height: 0.6,
                              thickness: 0.6,
                              indent: 52,
                              color: AppDesignTokens.hairlineColor(context),
                            ),
                        ],
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.selected,
    required this.accent,
    required this.isDark,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String badge;
  final bool selected;
  final Color accent;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: selected
          ? accent.withValues(alpha: isDark ? 0.11 : 0.06)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              CircularCheckToggle(checked: selected, color: accent, size: 22),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            selected ? FontWeight.w800 : FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: colorScheme.onSurface.withValues(alpha: 0.56),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: selected
                      ? accent.withValues(alpha: 0.14)
                      : colorScheme.onSurface.withValues(alpha: 0.055),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                    color: selected
                        ? accent
                        : colorScheme.onSurface.withValues(alpha: 0.55),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
