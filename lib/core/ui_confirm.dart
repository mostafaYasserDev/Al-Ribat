import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/l10n/app_localizations.dart';

Future<T?> _showAppleDialog<T>(
  BuildContext context, {
  required WidgetBuilder builder,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.42),
    transitionDuration: const Duration(milliseconds: 220),
    pageBuilder: (dialogContext, __, ___) => builder(dialogContext),
    transitionBuilder: (_, animation, __, dialogChild) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.92, end: 1.0).animate(curved),
          child: dialogChild,
        ),
      );
    },
  );
}

Future<bool> confirmDestructiveAction(
  BuildContext context, {
  required String title,
  required String message,
  String? confirmLabel,
  String? cancelLabel,
}) async {
  final l10n = AppLocalizations.of(context);
  final effectiveConfirm = confirmLabel ?? l10n.actionDelete;
  final effectiveCancel = cancelLabel ?? l10n.actionCancel;
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;
  final cardBg = theme.cardTheme.color ??
      (isDark ? const Color(0xFF111B2E) : Colors.white);

  final result = await _showAppleDialog<bool>(
    context,
    builder: (dialogContext) => Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 340),
            child: Material(
              color: cardBg,
              borderRadius: BorderRadius.circular(24),
              clipBehavior: Clip.antiAlias,
              elevation: 16,
              shadowColor: Colors.black.withValues(alpha: 0.25),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      message,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.65),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () =>
                                Navigator.pop(dialogContext, false),
                            child: Text(effectiveCancel),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            onPressed: () => Navigator.pop(dialogContext, true),
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFFF3B30)
                                  .withValues(alpha: 0.14),
                              foregroundColor: const Color(0xFFFF3B30),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            child: Text(
                              effectiveConfirm,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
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
      ),
    ),
  );
  return result ?? false;
}

enum ActivityDeleteOption { skipToday, endFuture, deleteCompletely }

Future<ActivityDeleteOption?> showActivityDeleteOptions(
  BuildContext context,
  String title,
) {
  final theme = Theme.of(context);
  final isDark = theme.brightness == Brightness.dark;
  final cardBg = theme.cardTheme.color ??
      (isDark ? const Color(0xFF111B2E) : Colors.white);
  final innerBg = isDark
      ? const Color(0xFF0A101D)
      : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45);
  final dividerColor = theme.colorScheme.onSurface.withValues(alpha: 0.08);

  return _showAppleDialog<ActivityDeleteOption>(
    context,
    builder: (dialogContext) => Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Material(
              color: cardBg,
              borderRadius: BorderRadius.circular(24),
              clipBehavior: Clip.antiAlias,
              elevation: 16,
              shadowColor: Colors.black.withValues(alpha: 0.25),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppLocalizations.of(context)
                                .deleteActivityTitle(title),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            AppLocalizations.of(context).deleteActivitySubtitle,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.6),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      decoration: BoxDecoration(
                        color: innerBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: dividerColor, width: 0.6),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        children: [
                          _DeleteOptionRow(
                            icon: Icons.skip_next_rounded,
                            color: const Color(0xFFFF9500),
                            title: AppLocalizations.of(context)
                                .deleteSkipTodayTitle,
                            subtitle: AppLocalizations.of(context)
                                .deleteSkipTodaySubtitle,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              Navigator.pop(
                                dialogContext,
                                ActivityDeleteOption.skipToday,
                              );
                            },
                          ),
                          Divider(
                            height: 0.6,
                            thickness: 0.6,
                            indent: 52,
                            color: dividerColor,
                          ),
                          _DeleteOptionRow(
                            icon: Icons.event_busy_rounded,
                            color: const Color(0xFF007AFF),
                            title: AppLocalizations.of(context)
                                .deleteEndFutureTitle,
                            subtitle: AppLocalizations.of(context)
                                .deleteEndFutureSubtitle,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              Navigator.pop(
                                dialogContext,
                                ActivityDeleteOption.endFuture,
                              );
                            },
                          ),
                          Divider(
                            height: 0.6,
                            thickness: 0.6,
                            indent: 52,
                            color: dividerColor,
                          ),
                          _DeleteOptionRow(
                            icon: Icons.delete_forever_rounded,
                            color: const Color(0xFFFF3B30),
                            title:
                                AppLocalizations.of(context).deleteForeverTitle,
                            subtitle: AppLocalizations.of(context)
                                .deleteForeverSubtitle,
                            isDestructive: true,
                            onTap: () {
                              HapticFeedback.mediumImpact();
                              Navigator.pop(
                                dialogContext,
                                ActivityDeleteOption.deleteCompletely,
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: Text(AppLocalizations.of(context).actionCancel),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _DeleteOptionRow extends StatelessWidget {
  const _DeleteOptionRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, size: 17, color: color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                        color: isDestructive ? color : null,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 11.5,
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.58),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
