import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui/responsive_layout.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/project_aggregate.dart';
import 'project_grid_card.dart';
import 'project_templates_catalog.dart';

class ProjectsGridView extends StatelessWidget {
  const ProjectsGridView({
    super.key,
    required this.projects,
    required this.onSelectProject,
    required this.onOpenTemplates,
    required this.onNewProject,
    this.onImportProject,
  });

  final List<ProjectAggregate> projects;
  final ValueChanged<ProjectAggregate> onSelectProject;
  final VoidCallback onOpenTemplates;
  final VoidCallback onNewProject;
  final VoidCallback? onImportProject;

  @override
  Widget build(BuildContext context) {
    if (projects.isEmpty) {
      return _buildEmptyState(context);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns =
            ResponsiveBreakpoints.projectsGridColumns(constraints.maxWidth);
        final showAddCard = projects.length % columns != 0;
        final totalItems = projects.length + (showAddCard ? 1 : 0);

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: totalItems,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: columns >= 4 ? 1.10 : 1.04,
          ),
          itemBuilder: (context, index) {
            if (showAddCard && index == projects.length) {
              return _StaggeredGridEntry(
                index: index,
                child: _AddProjectGridCard(onTap: onNewProject),
              );
            }
            final proj = projects[index];
            return _StaggeredGridEntry(
              index: index,
              child: ProjectGridCard(
                project: proj,
                onTap: () => onSelectProject(proj),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    final starterTemplates =
        ProjectStarterTemplate.localizedTemplates(l10n).take(3).toList();

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, 14 * (1 - t)),
          child: child,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: colorScheme.onSurface
                    .withValues(alpha: isDark ? 0.08 : 0.06),
                width: 0.8,
              ),
              boxShadow: isDark
                  ? null
                  : [
                      BoxShadow(
                        color: colorScheme.primary.withValues(alpha: 0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
            ),
            child: Column(
              children: [
                // Soft layered squircle halo
                Container(
                  width: 78,
                  height: 78,
                  decoration: BoxDecoration(
                    color: colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Icon(
                      Icons.folder_special_rounded,
                      size: 28,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.projectsEmptyTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.projectsEmptySubtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.6),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: _SoftActionButton(
                        icon: Icons.auto_awesome_rounded,
                        label: l10n.projectsTemplatesButton,
                        color: colorScheme.primary,
                        filled: false,
                        onTap: onOpenTemplates,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _SoftActionButton(
                        icon: Icons.add_rounded,
                        label: l10n.projectsNewButton,
                        color: colorScheme.primary,
                        filled: true,
                        onTap: onNewProject,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (onImportProject != null) ...[
            const SizedBox(height: 14),
            InsetGroupedCard(
              borderRadius: 20,
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    HapticFeedback.lightImpact();
                    onImportProject!();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    child: Row(
                      children: [
                        const SquircleIconBadge(
                          icon: Icons.qr_code_scanner_rounded,
                          color: Color(0xFF007AFF),
                          size: 40,
                          iconSize: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.projectsImportSharedTitle,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.projectsImportSharedSub,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurface
                                      .withValues(alpha: 0.6),
                                  fontSize: 11.5,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          size: 20,
                          color: colorScheme.onSurface.withValues(alpha: 0.35),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.projectsStarterSectionTitle,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface.withValues(alpha: 0.68),
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onOpenTemplates();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: Text(
                      l10n.projectsSeeAllTemplates,
                      style: theme.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          InsetGroupedCard(
            borderRadius: 20,
            child: Column(
              children: [
                for (var i = 0; i < starterTemplates.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: AppDesignTokens.hairline,
                      thickness: AppDesignTokens.hairline,
                      indent: 64,
                      color: AppDesignTokens.hairlineColor(context),
                    ),
                  _QuickTemplateRow(
                    template: starterTemplates[i],
                    tasksLabel: l10n.projTplTasksBadge(
                      starterTemplates[i].totalTasksCount,
                    ),
                    onTap: onOpenTemplates,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddProjectGridCard extends StatefulWidget {
  const _AddProjectGridCard({required this.onTap});

  final VoidCallback onTap;

  @override
  State<_AddProjectGridCard> createState() => _AddProjectGridCardState();
}

class _AddProjectGridCardState extends State<_AddProjectGridCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final primary = colorScheme.primary;

    return AnimatedScale(
      scale: _pressed ? 0.96 : 1.0,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOutCubic,
      child: Material(
        color: primary.withValues(alpha: isDark ? 0.08 : 0.045),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onHighlightChanged: (v) {
            if (_pressed != v) setState(() => _pressed = v);
          },
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onTap();
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: primary.withValues(alpha: isDark ? 0.22 : 0.16),
                width: 1.0,
              ),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: isDark ? 0.18 : 0.11),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.add_rounded,
                    color: primary,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.projectsNewButton,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: primary,
                    fontSize: 13.5,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickTemplateRow extends StatelessWidget {
  const _QuickTemplateRow({
    required this.template,
    required this.tasksLabel,
    required this.onTap,
  });

  final ProjectStarterTemplate template;
  final String tasksLabel;
  final VoidCallback onTap;

  Color _parseColor(String hex, Color fallback) {
    final cleaned = hex.replaceAll('#', '');
    final value = int.tryParse(cleaned, radix: 16);
    if (value == null) return fallback;
    return Color(0xFF000000 | value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = _parseColor(template.colorHex, colorScheme.primary);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              SquircleIconBadge(
                icon: AppIcons.getIconData(template.iconName),
                color: accent,
                size: 38,
                iconSize: 19,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      template.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      template.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.58),
                        fontSize: 11.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.11),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  tasksLabel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: accent,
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

class _SoftActionButton extends StatefulWidget {
  const _SoftActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.filled,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool filled;
  final VoidCallback onTap;

  @override
  State<_SoftActionButton> createState() => _SoftActionButtonState();
}

class _SoftActionButtonState extends State<_SoftActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final bg =
        widget.filled ? widget.color : widget.color.withValues(alpha: 0.11);
    final fg = widget.filled ? Colors.white : widget.color;

    return AnimatedScale(
      scale: _pressed ? 0.96 : 1.0,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeOutCubic,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onHighlightChanged: (v) {
            if (_pressed != v) setState(() => _pressed = v);
          },
          onTap: () {
            HapticFeedback.lightImpact();
            widget.onTap();
          },
          child: Container(
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: widget.filled
                  ? null
                  : Border.all(
                      color: widget.color.withValues(alpha: 0.18),
                      width: 0.8,
                    ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.icon, size: 18, color: fg),
                const SizedBox(width: 6),
                Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: fg,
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

class _StaggeredGridEntry extends StatelessWidget {
  const _StaggeredGridEntry({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final delayMs = (index * 45).clamp(0, 270);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + delayMs),
      curve: Curves.easeOutCubic,
      builder: (context, value, c) {
        final normalized = delayMs == 0
            ? value
            : ((value * (300 + delayMs) - delayMs) / 300).clamp(0.0, 1.0);
        return Opacity(
          opacity: normalized,
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - normalized)),
            child: Transform.scale(
              scale: 0.96 + (0.04 * normalized),
              child: c,
            ),
          ),
        );
      },
      child: child,
    );
  }
}
