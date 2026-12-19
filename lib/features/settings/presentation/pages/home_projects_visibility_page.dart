import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/projects/presentation/project_aggregate_ui.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

/// Dedicated settings sub-page to control whether project-linked tasks appear
/// on the Home screen globally and/or per specific project.
class HomeProjectsVisibilityPage extends ConsumerWidget {
  const HomeProjectsVisibilityPage({super.key});

  Future<void> _update(WidgetRef ref, AppSettings next) async {
    await ref.read(settingsProvider.notifier).updateSettings(next);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final projects = ref.watch(projectsProvider).valueOrNull ?? const [];
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final primary = colorScheme.primary;

    final hasOverrides = settings.projectHomeVisibility.isNotEmpty;

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          FrostedSettingsSliverAppBar(
            title: l10n.settingsHomeProjectsTitle,
            large: false,
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 10),
                SettingsGroupCard(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          SquircleIconBadge(
                            icon: settings.showProjectTasksOnHome
                                ? Icons.visibility_rounded
                                : Icons.visibility_off_rounded,
                            color: primary,
                            size: 38,
                            iconSize: 20,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.settingsHomeProjectsMasterTitle,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  l10n.settingsHomeProjectsMasterDesc,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurface
                                        .withValues(alpha: 0.62),
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Switch.adaptive(
                            value: settings.showProjectTasksOnHome,
                            activeTrackColor: primary,
                            onChanged: (value) {
                              HapticFeedback.selectionClick();
                              _update(
                                ref,
                                settings.copyWith(
                                  showProjectTasksOnHome: value,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                SettingsSectionHeader(
                  title: l10n.settingsHomeProjectsPerProjectHeader,
                ),
                if (projects.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: InsetGroupedCard(
                      padding: const EdgeInsets.all(18),
                      child: Text(
                        l10n.settingsHomeProjectsEmpty,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.65),
                          height: 1.45,
                        ),
                      ),
                    ),
                  )
                else
                  SettingsGroupCard(
                    dividerIndent: 62,
                    children: [
                      for (final proj in projects)
                        Builder(
                          builder: (_) {
                            final visible =
                                settings.isProjectVisibleOnHome(proj.name);
                            final isOverridden = settings.projectHomeVisibility
                                .containsKey(proj.name.trim());
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10,
                              ),
                              child: Row(
                                children: [
                                  SquircleIconBadge(
                                    icon: proj.icon,
                                    color: proj.color,
                                    size: 36,
                                    iconSize: 19,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          proj.name,
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 2),
                                        Row(
                                          children: [
                                            Text(
                                              l10n.projShareMsgStats(
                                                proj.totalTasks,
                                                proj.groups.length,
                                              ),
                                              style: theme.textTheme.bodySmall
                                                  ?.copyWith(
                                                color: colorScheme.onSurface
                                                    .withValues(alpha: 0.56),
                                              ),
                                            ),
                                            if (isOverridden) ...[
                                              const SizedBox(width: 6),
                                              Container(
                                                width: 6,
                                                height: 6,
                                                decoration: BoxDecoration(
                                                  color: proj.color,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Switch.adaptive(
                                    value: visible,
                                    activeTrackColor: proj.color,
                                    onChanged: (value) {
                                      HapticFeedback.selectionClick();
                                      final nextOverrides =
                                          Map<String, bool>.from(
                                        settings.projectHomeVisibility,
                                      );
                                      final key = proj.name.trim();
                                      if (value ==
                                          settings.showProjectTasksOnHome) {
                                        nextOverrides.remove(key);
                                      } else {
                                        nextOverrides[key] = value;
                                      }
                                      _update(
                                        ref,
                                        settings.copyWith(
                                          projectHomeVisibility: nextOverrides,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                if (hasOverrides) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: SoftActionButton(
                      label: l10n.settingsHomeProjectsResetBtn,
                      icon: Icons.restart_alt_rounded,
                      color: AppDesignTokens.hairlineColor(context)
                          .withValues(alpha: 0.8),
                      filled: false,
                      onTap: () {
                        HapticFeedback.lightImpact();
                        _update(
                          ref,
                          settings.copyWith(projectHomeVisibility: const {}),
                        );
                        appSnack(context, l10n.settingsHomeProjectsResetSnack);
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
