import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/project_aggregate.dart';
import 'project_grid_card.dart';

class ProjectsGridView extends StatelessWidget {
  const ProjectsGridView({
    super.key,
    required this.projects,
    required this.onSelectProject,
    required this.onOpenTemplates,
    required this.onNewProject,
  });

  final List<ProjectAggregate> projects;
  final ValueChanged<ProjectAggregate> onSelectProject;
  final VoidCallback onOpenTemplates;
  final VoidCallback onNewProject;

  @override
  Widget build(BuildContext context) {
    if (projects.isEmpty) {
      return _buildEmptyState(context);
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: projects.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.04,
      ),
      itemBuilder: (context, index) {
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
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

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
      child: Container(
        padding: const EdgeInsets.fromLTRB(22, 28, 22, 22),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color:
                colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.06),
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
