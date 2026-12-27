import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/services/diagnostic_log_service.dart';

class DiagnosticsSettingsPage extends ConsumerStatefulWidget {
  const DiagnosticsSettingsPage({super.key});

  @override
  ConsumerState<DiagnosticsSettingsPage> createState() =>
      _DiagnosticsSettingsPageState();
}

class _DiagnosticsSettingsPageState
    extends ConsumerState<DiagnosticsSettingsPage> {
  List<String> _entries = DiagnosticLogService.loadEntries();

  void _refresh() {
    if (!mounted) return;
    setState(() {
      _entries = DiagnosticLogService.loadEntries();
    });
  }

  Future<void> _openTelegram(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final uri = Uri.parse(DiagnosticLogService.telegramChannelUrl);
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok && context.mounted) {
        appSnack(context, l10n.aboutLinkOpenErr, isError: true);
      }
    } catch (_) {
      if (context.mounted) {
        appSnack(context, l10n.aboutLinkOpenErr, isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final enabled = settings.diagnosticLoggingEnabled;
    final hasLogs = _entries.isNotEmpty;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            FrostedSettingsSliverAppBar(title: l10n.diagSettingsTitle),
            SliverPadding(
              padding: const EdgeInsets.only(top: 10, bottom: 36),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    InsetGroupedCard(
                      child: SwitchListTile.adaptive(
                        secondary: const SquircleIconBadge(
                          icon: Icons.bug_report_outlined,
                          color: Color(0xFF007AFF),
                        ),
                        title: Text(
                          l10n.diagToggleTitle,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 14.5,
                          ),
                        ),
                        subtitle: Text(
                          l10n.diagToggleSub,
                          style: const TextStyle(fontSize: 12),
                        ),
                        value: enabled,
                        onChanged: (v) async {
                          HapticFeedback.selectionClick();
                          await ref
                              .read(settingsProvider.notifier)
                              .updateSettings(
                                settings.copyWith(
                                  diagnosticLoggingEnabled: v,
                                ),
                              );
                          _refresh();
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    InsetGroupedCard(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              l10n.diagEntriesCount(_entries.length),
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              l10n.diagTelegramHint,
                              style: theme.textTheme.bodySmall?.copyWith(
                                height: 1.4,
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.65),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Opacity(
                              opacity: hasLogs ? 1.0 : 0.45,
                              child: IgnorePointer(
                                ignoring: !hasLogs,
                                child: SoftActionButton(
                                  label: l10n.diagShareBtn,
                                  icon: Icons.ios_share_rounded,
                                  color: colorScheme.primary,
                                  onTap: () {
                                    HapticFeedback.lightImpact();
                                    DiagnosticLogService.shareLogs();
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            SoftActionButton(
                              label: l10n.diagTelegramBtn,
                              icon: Icons.send_rounded,
                              color: const Color(0xFF0088CC),
                              onTap: () {
                                HapticFeedback.selectionClick();
                                _openTelegram(context);
                              },
                            ),
                            const SizedBox(height: 8),
                            Opacity(
                              opacity: hasLogs ? 1.0 : 0.45,
                              child: IgnorePointer(
                                ignoring: !hasLogs,
                                child: SoftActionButton(
                                  label: l10n.diagClearBtn,
                                  icon: Icons.delete_outline_rounded,
                                  color: const Color(0xFFFF3B30),
                                  onTap: () async {
                                    HapticFeedback.lightImpact();
                                    await DiagnosticLogService.clear();
                                    _refresh();
                                    if (context.mounted) {
                                      appSnack(
                                        context,
                                        l10n.diagClearedSnack,
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SettingsSectionHeader(title: l10n.diagPreviewHeader),
                    InsetGroupedCard(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: hasLogs
                            ? ConstrainedBox(
                                constraints:
                                    const BoxConstraints(maxHeight: 260),
                                child: SingleChildScrollView(
                                  child: Directionality(
                                    textDirection: TextDirection.ltr,
                                    child: SelectableText(
                                      DiagnosticLogService.buildExportText(),
                                      style: TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 11.5,
                                        height: 1.4,
                                        color: colorScheme.onSurface
                                            .withValues(alpha: 0.8),
                                      ),
                                    ),
                                  ),
                                ),
                              )
                            : Text(
                                l10n.diagEmptyPreview,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurface
                                      .withValues(alpha: 0.55),
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
