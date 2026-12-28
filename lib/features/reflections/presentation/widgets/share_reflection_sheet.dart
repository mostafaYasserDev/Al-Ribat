import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/reflection_entry.dart';
import 'reflection_share_card.dart';

class ShareReflectionSheet extends ConsumerStatefulWidget {
  const ShareReflectionSheet({super.key, required this.entry});

  final ReflectionEntry entry;

  static Future<void> show(BuildContext context, ReflectionEntry entry) {
    final theme = Theme.of(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDesignTokens.radiusSheet),
        ),
      ),
      builder: (_) => ShareReflectionSheet(entry: entry),
    );
  }

  @override
  ConsumerState<ShareReflectionSheet> createState() =>
      _ShareReflectionSheetState();
}

class _ShareReflectionSheetState extends ConsumerState<ShareReflectionSheet> {
  final _captureKey = GlobalKey();
  ReflectionShareStyle _style = ReflectionShareStyle.emerald;
  ReflectionShareRatio _ratio = ReflectionShareRatio.auto;
  bool _showTitle = true;
  bool _showDate = true;
  bool _showPrayer = true;
  bool _showMood = true;
  bool _showProject = false; // hidden by default for privacy
  bool _showBrand = true;
  bool _exporting = false;

  ReflectionShareCard _buildCard(AppFontFamily fontFamily) {
    return ReflectionShareCard(
      entry: widget.entry,
      style: _style,
      ratio: _ratio,
      fontFamily: fontFamily,
      showTitle: _showTitle,
      showDate: _showDate,
      showPrayer: _showPrayer,
      showMood: _showMood,
      showProject: _showProject,
      showBrand: _showBrand,
    );
  }

  Future<void> _shareAsPng() async {
    if (_exporting) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _exporting = true);
    try {
      await WidgetsBinding.instance.endOfFrame;
      final boundary = _captureKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) {
        throw StateError('Missing render boundary');
      }
      final image = await boundary.toImage(pixelRatio: 3.0);
      final bytes = await () async {
        try {
          final byteData =
              await image.toByteData(format: ui.ImageByteFormat.png);
          if (byteData == null) {
            throw StateError('Failed to encode PNG');
          }
          return byteData.buffer.asUint8List();
        } finally {
          image.dispose();
        }
      }();
      final tempDir = await getTemporaryDirectory();
      final file = File(
        '${tempDir.path}/ribat_reflection_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(bytes, flush: true);

      await Share.shareXFiles([XFile(file.path, mimeType: 'image/png')]);
    } catch (_) {
      if (mounted) {
        appSnack(context, l10n.reflectionShareImageErr);
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _shareAsText(AppFontFamily fontFamily) async {
    final text = _buildCard(fontFamily).buildFormattedText(context);
    if (text.isEmpty) return;
    try {
      await Share.share(text);
    } catch (_) {
      if (mounted) {
        await _copyText(fontFamily);
      }
    }
  }

  Future<void> _copyText(AppFontFamily fontFamily) async {
    final l10n = AppLocalizations.of(context);
    final text = _buildCard(fontFamily).buildFormattedText(context);
    if (text.isEmpty) return;
    await Clipboard.setData(ClipboardData(text: text));
    HapticFeedback.selectionClick();
    if (mounted) {
      appSnack(context, l10n.reflectionEntryCopiedForShare);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final fontFamily = ref.watch(settingsProvider).valueOrNull?.fontFamily ??
        AppFontFamily.thmanyah;
    final entry = widget.entry;
    final hasTitle = entry.title?.trim().isNotEmpty ?? false;
    final hasPrayer = entry.prayerPhaseName?.isNotEmpty ?? false;
    final hasMood = entry.moods.isNotEmpty;
    final hasProject = entry.linkedContextTitle?.isNotEmpty ?? false;

    final styles = [
      (
        value: ReflectionShareStyle.emerald,
        label: l10n.reflectionShareStyleEmerald,
        color: const Color(0xFF165B43),
      ),
      (
        value: ReflectionShareStyle.cream,
        label: l10n.reflectionShareStyleCream,
        color: const Color(0xFFC2A878),
      ),
      (
        value: ReflectionShareStyle.midnight,
        label: l10n.reflectionShareStyleMidnight,
        color: const Color(0xFF3B4F82),
      ),
      (
        value: ReflectionShareStyle.mood,
        label: l10n.reflectionShareStyleMood,
        color: const Color(0xFFAF52DE),
      ),
      (
        value: ReflectionShareStyle.minimal,
        label: l10n.reflectionShareStyleMinimal,
        color: const Color(0xFF6B7280),
      ),
    ];

    final ratios = [
      (value: ReflectionShareRatio.auto, label: l10n.reflectionShareRatioAuto),
      (
        value: ReflectionShareRatio.square,
        label: l10n.reflectionShareRatioSquare,
      ),
      (
        value: ReflectionShareRatio.story,
        label: l10n.reflectionShareRatioStory,
      ),
    ];

    return Directionality(
      textDirection: Directionality.of(context),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.88,
        minChildSize: 0.55,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Column(
          children: [
            AppSheetHeader(
              icon: Icons.ios_share_rounded,
              title: l10n.reflectionShareTitle,
              subtitle: l10n.reflectionShareSubtitle,
              color: colorScheme.primary,
            ),
            Expanded(
              child: ListView(
                controller: scrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                children: [
                  // Live PNG Preview
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: _ratio == ReflectionShareRatio.story
                            ? 240
                            : double.infinity,
                      ),
                      child: RepaintBoundary(
                        key: _captureKey,
                        child: _buildCard(fontFamily),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Style & Ratio controls
                  Text(
                    l10n.reflectionShareTemplateSection,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  EdgeFadeHorizontalList(
                    padding: EdgeInsets.zero,
                    children: [
                      for (final s in styles)
                        SelectablePill(
                          label: s.label,
                          selected: _style == s.value,
                          color: s.color,
                          compact: true,
                          icon: Icons.palette_outlined,
                          selectedIcon: Icons.check_circle_rounded,
                          onTap: () => setState(() => _style = s.value),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final r in ratios)
                        SelectablePill(
                          label: r.label,
                          selected: _ratio == r.value,
                          color: colorScheme.primary,
                          compact: true,
                          icon: Icons.crop_rounded,
                          selectedIcon: Icons.check_circle_rounded,
                          onTap: () => setState(() => _ratio = r.value),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Privacy Toggles
                  Text(
                    l10n.reflectionSharePrivacySection,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  InsetGroupedCard(
                    elevationShadow: false,
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: [
                        if (hasTitle)
                          SelectablePill(
                            label: l10n.reflectionShareShowTitle,
                            selected: _showTitle,
                            color: colorScheme.primary,
                            compact: true,
                            onTap: () =>
                                setState(() => _showTitle = !_showTitle),
                          ),
                        SelectablePill(
                          label: l10n.reflectionShareShowDate,
                          selected: _showDate,
                          color: colorScheme.primary,
                          compact: true,
                          onTap: () => setState(() => _showDate = !_showDate),
                        ),
                        if (hasPrayer)
                          SelectablePill(
                            label: l10n.reflectionShareShowPrayer,
                            selected: _showPrayer,
                            color: colorScheme.primary,
                            compact: true,
                            onTap: () =>
                                setState(() => _showPrayer = !_showPrayer),
                          ),
                        if (hasMood)
                          SelectablePill(
                            label: l10n.reflectionShareShowMood,
                            selected: _showMood,
                            color: colorScheme.primary,
                            compact: true,
                            onTap: () => setState(() => _showMood = !_showMood),
                          ),
                        if (hasProject)
                          SelectablePill(
                            label: l10n.reflectionShareShowProject,
                            selected: _showProject,
                            color: colorScheme.primary,
                            compact: true,
                            onTap: () =>
                                setState(() => _showProject = !_showProject),
                          ),
                        SelectablePill(
                          label: l10n.reflectionShareShowBrand,
                          selected: _showBrand,
                          color: colorScheme.primary,
                          compact: true,
                          onTap: () => setState(() => _showBrand = !_showBrand),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Bottom Actions
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _exporting
                        ? Container(
                            height: 48,
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withValues(alpha: 0.8),
                              borderRadius: BorderRadius.circular(
                                AppDesignTokens.radiusControl,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.3,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            ),
                          )
                        : SoftActionButton(
                            label: l10n.reflectionShareAsImageBtn,
                            icon: Icons.image_outlined,
                            color: colorScheme.primary,
                            filled: true,
                            height: 48,
                            onTap: _shareAsPng,
                          ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: SoftActionButton(
                            label: l10n.reflectionShareAsTextBtn,
                            icon: Icons.ios_share_rounded,
                            color: colorScheme.primary,
                            height: 42,
                            onTap: () => _shareAsText(fontFamily),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: SoftActionButton(
                            label: l10n.reflectionShareCopyTextBtn,
                            icon: Icons.copy_rounded,
                            color: colorScheme.onSurfaceVariant,
                            height: 42,
                            onTap: () => _copyText(fontFamily),
                          ),
                        ),
                      ],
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
