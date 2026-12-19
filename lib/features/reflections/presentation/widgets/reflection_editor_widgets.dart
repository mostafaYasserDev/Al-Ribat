import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

class ReflectionBottomComposeBar extends StatelessWidget {
  const ReflectionBottomComposeBar({
    super.key,
    required this.moodBtnKey,
    required this.projectBtnKey,
    required this.moodCount,
    this.moodColor,
    required this.hasProject,
    required this.showProjectAction,
    required this.hasChanges,
    required this.isSaving,
    this.wordCount = 0,
    required this.onPickMoods,
    required this.onPickProject,
  });

  final GlobalKey moodBtnKey;
  final GlobalKey projectBtnKey;
  final int moodCount;
  final Color? moodColor;
  final bool hasProject;
  final bool showProjectAction;
  final bool hasChanges;
  final bool isSaving;
  final int wordCount;
  final VoidCallback onPickMoods;
  final VoidCallback onPickProject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final surface = isDark ? const Color(0xFF141E30) : Colors.white;
    final barBg = surface.withValues(alpha: isDark ? 0.86 : 0.90);
    final statusColor = isSaving
        ? const Color(0xFF007AFF)
        : hasChanges
            ? const Color(0xFFFF9500)
            : const Color(0xFF34C759);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 10),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.08),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                  color: barBg,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: AppDesignTokens.hairlineColor(context),
                    width: AppDesignTokens.hairline,
                  ),
                ),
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
                                color: moodColor ?? theme.colorScheme.primary,
                                isActive: moodCount > 0,
                                onTap: onPickMoods,
                              ),
                            ),
                            if (showProjectAction) ...[
                              const SizedBox(width: 6),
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
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (wordCount > 0) ...[
                            Text(
                              l10n.reflectionEditorWordCount(wordCount),
                              style: theme.textTheme.labelSmall?.copyWith(
                                fontSize: 11,
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.48),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                          AnimatedContainer(
                            duration: AppDesignTokens.fast,
                            width: 7,
                            height: 7,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: statusColor,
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
                    ),
                  ],
                ),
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

    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          HapticFeedback.selectionClick();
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
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4.5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withValues(alpha: 0.22),
          width: AppDesignTokens.hairline,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.5, color: color),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
          if (onRemove != null) ...[
            const SizedBox(width: 5),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                onRemove!();
              },
              child: Icon(Icons.close_rounded, size: 13.5, color: color),
            ),
          ],
        ],
      ),
    );
  }
}
