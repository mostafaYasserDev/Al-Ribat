import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

class ReflectionBottomComposeBar extends StatelessWidget {
  const ReflectionBottomComposeBar({
    super.key,
    required this.moodBtnKey,
    required this.projectBtnKey,
    required this.moodCount,
    required this.hasProject,
    required this.showProjectAction,
    required this.hasChanges,
    required this.isSaving,
    required this.onPickMoods,
    required this.onPickProject,
  });

  final GlobalKey moodBtnKey;
  final GlobalKey projectBtnKey;
  final int moodCount;
  final bool hasProject;
  final bool showProjectAction;
  final bool hasChanges;
  final bool isSaving;
  final VoidCallback onPickMoods;
  final VoidCallback onPickProject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final barBg = (theme.cardTheme.color ??
            (isDark ? const Color(0xFF111B2E) : Colors.white))
        .withValues(alpha: 0.88);

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: BoxDecoration(
            color: barBg,
            border: Border(
              top: BorderSide(
                color: theme.colorScheme.onSurface
                    .withValues(alpha: isDark ? 0.09 : 0.07),
                width: 0.6,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          KeyedSubtree(
                            key: moodBtnKey,
                            child: ReflectionBottomActionButton(
                              icon: Icons.mood_rounded,
                              label: moodCount > 0
                                  ? l10n.reflectionEditorMoodsCount(moodCount)
                                  : l10n.reflectionEditorAddMood,
                              color: theme.colorScheme.primary,
                              isActive: moodCount > 0,
                              onTap: onPickMoods,
                            ),
                          ),
                          if (showProjectAction) ...[
                            const SizedBox(width: 8),
                            KeyedSubtree(
                              key: projectBtnKey,
                              child: ReflectionBottomActionButton(
                                icon: Icons.folder_rounded,
                                label: hasProject
                                    ? l10n.reflectionEditorProjectSelected
                                    : l10n.reflectionEditorLinkProject,
                                color: const Color(0xFF007AFF),
                                isActive: hasProject,
                                onTap: onPickProject,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSaving
                              ? const Color(0xFF007AFF)
                              : hasChanges
                                  ? const Color(0xFFFF9500)
                                  : const Color(0xFF34C759),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        isSaving
                            ? l10n.reflectionEditorSaving
                            : hasChanges
                                ? l10n.reflectionEditorEditing
                                : l10n.reflectionEditorSaved,
                        style: theme.textTheme.labelSmall?.copyWith(
                          fontSize: 11,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.56),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ReflectionBottomActionButton extends StatelessWidget {
  const ReflectionBottomActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.isActive,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bg = isActive
        ? color.withValues(alpha: isDark ? 0.22 : 0.12)
        : theme.colorScheme.onSurface.withValues(alpha: isDark ? 0.08 : 0.05);
    final fg =
        isActive ? color : theme.colorScheme.onSurface.withValues(alpha: 0.72);

    return PressableScale(
      onTap: onTap,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            onTap();
          },
          splashColor: color.withValues(alpha: 0.12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 16, color: fg),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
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

class ReflectionEditorBadge extends StatelessWidget {
  const ReflectionEditorBadge({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.onRemove,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
          if (onRemove != null) ...[
            const SizedBox(width: 4),
            InkWell(
              onTap: onRemove,
              child: Icon(Icons.close_rounded, size: 13, color: color),
            ),
          ],
        ],
      ),
    );
  }
}
