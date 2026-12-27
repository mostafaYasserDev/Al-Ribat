import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/services/diagnostic_log_service.dart';

/// Shows the one-time, strictly optional diagnostic error log opt-in dialog
/// immediately after the location & notification onboarding prompt.
Future<void> showDiagnosticOptInDialog(
  BuildContext context,
  WidgetRef ref,
) async {
  if (!Hive.isBoxOpen('meta_box')) return;
  final box = Hive.box<String>('meta_box');
  if (box.get(DiagnosticLogService.promptShownKey) == '1') return;
  if (!context.mounted) return;

  await showGeneralDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierLabel: 'diagnostic_opt_in',
    barrierColor: Colors.black.withValues(alpha: 0.42),
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (ctx, _, __) => _DiagnosticOptInCard(ref: ref, box: box),
    transitionBuilder: (ctx, anim, _, child) {
      final curved = CurvedAnimation(
        parent: anim,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10 * anim.value,
          sigmaY: 10 * anim.value,
        ),
        child: FadeTransition(
          opacity: anim,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.92, end: 1.0).animate(curved),
            child: child,
          ),
        ),
      );
    },
  );
}

class _DiagnosticOptInCard extends StatelessWidget {
  const _DiagnosticOptInCard({
    required this.ref,
    required this.box,
  });

  final WidgetRef ref;
  final Box<String> box;

  Future<void> _decide(BuildContext ctx, bool enabled) async {
    HapticFeedback.selectionClick();
    final cur = ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
    await ref
        .read(settingsProvider.notifier)
        .updateSettings(cur.copyWith(diagnosticLoggingEnabled: enabled));
    await box.put(DiagnosticLogService.promptShownKey, '1');
    if (ctx.mounted) Navigator.pop(ctx);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
              decoration: BoxDecoration(
                color: theme.cardColor.withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.22),
                    blurRadius: 32,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SettingsIconBadge(
                      icon: Icons.bug_report_outlined,
                      color: Color(0xFF007AFF),
                      size: 54,
                      iconSize: 28,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.diagPromptTitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.diagPromptBody,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        height: 1.45,
                        color: colorScheme.onSurface.withValues(alpha: 0.72),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _InfoRow(
                      icon: Icons.check_circle_outline_rounded,
                      color: const Color(0xFF34C759),
                      text: l10n.diagPromptIncluded,
                    ),
                    const SizedBox(height: 8),
                    _InfoRow(
                      icon: Icons.shield_outlined,
                      color: colorScheme.primary,
                      text: l10n.diagPromptExcluded,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: SoftActionButton(
                        label: l10n.diagPromptEnable,
                        icon: Icons.check_rounded,
                        color: colorScheme.primary,
                        onTap: () => _decide(context, true),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => _decide(context, false),
                        child: Text(
                          l10n.diagPromptSkip,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color:
                                colorScheme.onSurface.withValues(alpha: 0.65),
                          ),
                        ),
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 17, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
