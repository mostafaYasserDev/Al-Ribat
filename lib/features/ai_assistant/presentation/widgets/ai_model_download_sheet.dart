import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../settings/presentation/widgets/settings_ui_components.dart';
import '../../application/ai_providers.dart';
import '../../data/model_download_manager.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/ai_local_model_spec.dart';

Future<bool?> showModelDownloadSheet(
  BuildContext context,
  LocalModelSpec spec,
) {
  final container = ProviderScope.containerOf(context, listen: false);
  container.read(aiDownloadSheetOpenProvider.notifier).state = true;
  return showModalBottomSheet<bool>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    isDismissible: true,
    enableDrag: true,
    builder: (_) => _ModelDownloadSheet(spec: spec),
  ).whenComplete(() {
    container.read(aiDownloadSheetOpenProvider.notifier).state = false;
  });
}

class _ModelDownloadSheet extends ConsumerWidget {
  const _ModelDownloadSheet({required this.spec});

  final LocalModelSpec spec;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dlState = ref.watch(aiModelDownloadProvider);
    final downloaded =
        ref.watch(downloadedModelsProvider).valueOrNull ?? const {};
    final isDownloaded = downloaded[spec.id] != null;
    final isThisSpec = dlState.activeSpec?.id == spec.id;
    final progress = isThisSpec
        ? dlState.progress
        : const ModelDownloadProgress(status: ModelDownloadStatus.idle);
    final isDownloading = progress.status == ModelDownloadStatus.downloading;
    final isPaused = progress.status == ModelDownloadStatus.paused;
    final isCompleted =
        isDownloaded || progress.status == ModelDownloadStatus.completed;

    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final receivedMb =
        (progress.receivedBytes / (1024 * 1024)).toStringAsFixed(1);
    final totalMb = progress.totalBytes > 0
        ? (progress.totalBytes / (1024 * 1024)).toStringAsFixed(0)
        : spec.sizeMb.toString();
    final speedMb =
        (progress.bytesPerSecond / (1024 * 1024)).toStringAsFixed(1);
    final ramGb = (spec.requiredRamMb / 1000).toStringAsFixed(1);
    final pct = (progress.fraction * 100).round();

    return Directionality(
      textDirection: Directionality.of(context),
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  SettingsIconBadge(
                    icon: isCompleted
                        ? Icons.check_circle_rounded
                        : Icons.memory_rounded,
                    color: isCompleted
                        ? const Color(0xFF34C759)
                        : const Color(0xFF5856D6),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      spec.displayName,
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.right,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF34C759).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.verified_rounded,
                        size: 20,
                        color: Color(0xFF34C759),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.aiDlCompletedReady,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF1F7A3E),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF9500).withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    l10n.aiDlResourceWarning(spec.sizeMb, ramGb),
                    style: theme.textTheme.bodySmall?.copyWith(height: 1.55),
                  ),
                ),
                if (progress.status == ModelDownloadStatus.error &&
                    progress.errorMessage != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    progress.errorMessage!,
                    style: const TextStyle(
                      color: Color(0xFFFF3B30),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
                if (isDownloading || isPaused) ...[
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(
                      value: progress.totalBytes > 0 ? progress.fraction : null,
                      minHeight: 7,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        isPaused
                            ? l10n.aiDlPausedAtPct(pct)
                            : l10n.aiDlProgressMb(receivedMb, totalMb),
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (isDownloading)
                        Text(
                          l10n.aiDlSpeedMb(speedMb),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
              const SizedBox(height: 16),
              if (isCompleted)
                PressableScale(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    Navigator.of(context).pop(true);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Center(
                      child: Text(
                        l10n.actionDone,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                )
              else if (isDownloading)
                Row(
                  children: [
                    Expanded(
                      child: PressableScale(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          ref
                              .read(aiModelDownloadProvider.notifier)
                              .pauseDownload();
                          Navigator.of(context).pop(false);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFFFF9500).withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Center(
                            child: Text(
                              l10n.aiDlResumeLater,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFFF9500),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: PressableScale(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          Navigator.of(context).pop(false);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: colorScheme.primary,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Center(
                            child: Text(
                              l10n.aiDlContinueBg,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: PressableScale(
                        onTap: () => Navigator.of(context).pop(false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color:
                                colorScheme.onSurface.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Center(
                            child: Text(
                              l10n.actionClose,
                              style:
                                  const TextStyle(fontWeight: FontWeight.w700),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: PressableScale(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          ref
                              .read(aiModelDownloadProvider.notifier)
                              .startDownload(spec);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: colorScheme.primary,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Center(
                            child: Text(
                              isPaused ? l10n.aiDlResumeBtn : l10n.aiDlStartBtn,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
