import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../settings/presentation/widgets/settings_ui_components.dart';
import '../../application/ai_providers.dart';
import '../../data/model_download_manager.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'ai_model_download_sheet.dart';

class AiDownloadFloatingPill extends ConsumerWidget {
  const AiDownloadFloatingPill({super.key, this.navigatorKey});

  final GlobalKey<NavigatorState>? navigatorKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sheetOpen = ref.watch(aiDownloadSheetOpenProvider);
    final dlState = ref.watch(aiModelDownloadProvider);
    final spec = dlState.activeSpec;
    final status = dlState.progress.status;
    final visible = !sheetOpen &&
        spec != null &&
        (status == ModelDownloadStatus.downloading ||
            status == ModelDownloadStatus.paused ||
            status == ModelDownloadStatus.completed);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 280),
      switchInCurve: Curves.easeOutBack,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, anim) {
        return SizeTransition(
          sizeFactor: anim,
          alignment: AlignmentDirectional.topCenter,
          child: FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.3),
                end: Offset.zero,
              ).animate(anim),
              child: child,
            ),
          ),
        );
      },
      child: !visible
          ? const SizedBox.shrink(key: ValueKey('pill_hidden'))
          : Padding(
              key: ValueKey('${spec.id}_${status.name}'),
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
              child: Material(
                color: Colors.transparent,
                child: PressableScale(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    final navCtx = navigatorKey?.currentContext ?? context;
                    showModelDownloadSheet(navCtx, spec);
                  },
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                      child: _CompactPillBody(
                        specName: spec.displayName,
                        progress: dlState.progress,
                        onPrimaryAction: () {
                          HapticFeedback.selectionClick();
                          if (status == ModelDownloadStatus.paused) {
                            ref
                                .read(aiModelDownloadProvider.notifier)
                                .startDownload(spec);
                          } else if (status ==
                              ModelDownloadStatus.downloading) {
                            ref
                                .read(aiModelDownloadProvider.notifier)
                                .pauseDownload();
                          } else {
                            ref
                                .read(aiModelDownloadProvider.notifier)
                                .clearStatus();
                          }
                        },
                        onClose: () {
                          HapticFeedback.selectionClick();
                          if (status == ModelDownloadStatus.downloading) {
                            ref
                                .read(aiModelDownloadProvider.notifier)
                                .cancelDownload();
                          } else {
                            ref
                                .read(aiModelDownloadProvider.notifier)
                                .clearStatus();
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class _CompactPillBody extends StatelessWidget {
  const _CompactPillBody({
    required this.specName,
    required this.progress,
    required this.onPrimaryAction,
    required this.onClose,
  });

  final String specName;
  final ModelDownloadProgress progress;
  final VoidCallback onPrimaryAction;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDone = progress.status == ModelDownloadStatus.completed;
    final isPaused = progress.status == ModelDownloadStatus.paused;
    final accent = isDone
        ? const Color(0xFF34C759)
        : (isPaused ? const Color(0xFFFF9500) : const Color(0xFF5856D6));
    final pct = (progress.fraction * 100).round();

    final subtitle = isDone
        ? l10n.aiDlCompletedReady
        : isPaused
            ? l10n.aiDlPausedAtPct(pct)
            : l10n.aiDlSpeedWithPct(
                pct,
                (progress.bytesPerSecond / (1024 * 1024)).toStringAsFixed(1),
              );

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 10, 7),
            child: Row(
              children: [
                Icon(
                  isDone
                      ? Icons.check_circle_rounded
                      : (isPaused
                          ? Icons.pause_circle_filled_rounded
                          : Icons.downloading_rounded),
                  size: 18,
                  color: accent,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        specName,
                        textDirection: TextDirection.ltr,
                        textAlign: TextAlign.right,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.65),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isDone)
                  GestureDetector(
                    onTap: onPrimaryAction,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        isPaused ? l10n.aiDlResumeBtn : l10n.aiDlPauseBtn,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: accent,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: onClose,
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: colorScheme.onSurface.withValues(alpha: 0.55),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (!isDone)
            LinearProgressIndicator(
              value: progress.totalBytes > 0 ? progress.fraction : null,
              minHeight: 2.5,
              backgroundColor: accent.withValues(alpha: 0.12),
              valueColor: AlwaysStoppedAnimation<Color>(accent),
            ),
        ],
      ),
    );
  }
}
