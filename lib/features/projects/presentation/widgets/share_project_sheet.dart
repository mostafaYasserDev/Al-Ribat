import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../data/cloud_project_share_service.dart';
import '../../data/project_metadata_service.dart';
import '../../data/project_share_service.dart';
import '../../domain/project_aggregate.dart';
import '../../domain/project_models.dart';
import '../../domain/project_share_package.dart';
import '../project_aggregate_ui.dart';

class ShareProjectSheet extends StatefulWidget {
  const ShareProjectSheet({
    super.key,
    required this.project,
    required this.groups,
    required this.projectInfo,
  });

  final ProjectAggregate project;
  final List<ProjectGroupInfo> groups;
  final ProjectDetailsInfo? projectInfo;

  static Future<void> open(
    BuildContext context, {
    required ProjectAggregate project,
  }) {
    final groups = ProjectGroupsService.getGroups(project.name);
    final info = ProjectGroupsService.getProjectInfo(project.name);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ShareProjectSheet(
        project: project,
        groups: groups,
        projectInfo: info,
      ),
    );
  }

  @override
  State<ShareProjectSheet> createState() => _ShareProjectSheetState();
}

class _ShareProjectSheetState extends State<ShareProjectSheet> {
  final _authorCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  final _qrCardKey = GlobalKey();

  /// Pinned once per sheet open (date-only UTC) so the QR code & share code
  /// NEVER scramble on unrelated rebuilds, taps, or focus changes.
  late final DateTime _stableExportDate;
  late final Set<String> _selectedGroups;
  late bool _includeGeneral;
  bool _compactQr = true;
  bool _sharingFile = false;
  bool _sharingQrImage = false;
  bool _publishingCloud = false;
  bool _isPublicCommunity = false;
  final String _communityCategory = 'faithAndKnowledge';
  ProjectShareMeta? _cloudMeta;
  int? _cloudInstallCount;

  Timer? _debounce;
  late ProjectSharePackage _package;
  late String _compressedCode;
  late String _qrCode;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now().toUtc();
    _stableExportDate = DateTime.utc(now.year, now.month, now.day);
    _cloudMeta = ProjectGroupsService.getShareMeta(widget.project.name);
    _selectedGroups = {
      ...widget.groups.map((g) => g.name),
      ...widget.project.groups.keys,
    };
    _includeGeneral = widget.project.generalTasks.isNotEmpty;
    _recomputePayload();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _authorCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  List<ActivityItem> get _allProjectTasks => [
        for (final list in widget.project.groups.values) ...list,
        ...widget.project.generalTasks,
      ];

  void _recomputePayload() {
    final allGroups = <ProjectGroupInfo>[
      ...widget.groups,
      for (final gName in widget.project.groups.keys)
        if (!widget.groups.any((g) => g.name == gName))
          ProjectGroupInfo(name: gName),
    ];

    _package = ProjectSharePackage.fromProject(
      projectName: widget.project.name,
      projectInfo: widget.projectInfo,
      groups: allGroups,
      tasks: _allProjectTasks,
      includedGroups: _selectedGroups,
      includeGeneralTasks: _includeGeneral,
      authorName: _authorCtrl.text,
      note: _noteCtrl.text,
      exportedAt: _stableExportDate,
    );
    _compressedCode = ProjectShareCodec.encodeToCode(_package);
    final cloudCode = _cloudMeta?.shortCode;
    if (cloudCode != null && ProjectShareCodec.isValidShortCode(cloudCode)) {
      _qrCode = cloudCode;
    } else {
      _qrCode = _compactQr
          ? ProjectShareCodec.encodeCompactForQr(_package)
          : _compressedCode;
    }
  }

  void _scheduleRecompute() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(_recomputePayload);
    });
  }

  String get _activeMessageCode => (_cloudMeta?.shortCode != null &&
          ProjectShareCodec.isValidShortCode(_cloudMeta!.shortCode))
      ? _cloudMeta!.shortCode
      : _compressedCode;

  String _mapCloudError(AppLocalizations l10n, CloudShareException err) {
    return switch (err.code) {
      CloudShareErrorCode.unavailable => l10n.projCloudUnavailable,
      CloudShareErrorCode.signInRequired => l10n.projCloudSignInRequired,
      CloudShareErrorCode.invalidCode => l10n.projCloudErrInvalidCode,
      CloudShareErrorCode.notFound => l10n.projCloudErrNotFound,
      CloudShareErrorCode.permissionDenied => l10n.projCloudErrPermission,
      CloudShareErrorCode.networkError => l10n.projCloudErrNetwork,
    };
  }

  Future<void> _publishCloud() async {
    final l10n = AppLocalizations.of(context);
    _recomputePayload();
    if (_package.tasks.isEmpty && _package.groups.isEmpty) {
      appSnack(context, l10n.projShareNothingSelected);
      return;
    }
    setState(() => _publishingCloud = true);
    try {
      final isUpdate = _cloudMeta != null && _cloudMeta!.isOwner;
      final res = await CloudProjectShareService.publishOrUpdate(
        _package,
        existingShortCode: isUpdate ? _cloudMeta!.shortCode : null,
        isPublic: _isPublicCommunity,
        category: _communityCategory,
      );
      if (!mounted) return;
      setState(() {
        _cloudMeta = ProjectShareMeta(
          shortCode: res.shortCode,
          isOwner: true,
          version: res.version,
        );
        _cloudInstallCount = res.installCount;
        _recomputePayload();
      });
      HapticFeedback.lightImpact();
      appSnack(
        context,
        isUpdate
            ? l10n.projCloudUpdatedSnack(res.version)
            : l10n.projCloudPublishedSnack(res.shortCode),
      );
    } on CloudShareException catch (e) {
      if (mounted) appSnack(context, _mapCloudError(l10n, e));
    } catch (_) {
      if (mounted) appSnack(context, l10n.projCloudErrNetwork);
    } finally {
      if (mounted) setState(() => _publishingCloud = false);
    }
  }

  Future<void> _togglePublicCommunity(bool value) async {
    final meta = _cloudMeta;
    if (meta == null || !meta.isOwner) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _isPublicCommunity = value);
    try {
      await CloudProjectShareService.setPublicListing(
        meta.shortCode,
        isPublic: value,
        category: _communityCategory,
      );
      if (mounted) {
        appSnack(
          context,
          value
              ? l10n.projCommunityPublishedSnack
              : l10n.projCommunityUnpublishedSnack,
        );
      }
    } on CloudShareException catch (e) {
      if (mounted) {
        setState(() => _isPublicCommunity = !value);
        appSnack(context, _mapCloudError(l10n, e));
      }
    }
  }

  String _formattedMessage(AppLocalizations l10n) {
    return ProjectShareCodec.formatShareMessage(
      package: _package,
      code: _activeMessageCode,
      headerLine: l10n.projShareMsgHeader(_package.projectName),
      authorLine: _package.authorName != null
          ? l10n.projImportByAuthor(_package.authorName!)
          : null,
      statsLine: l10n.projShareMsgStats(
        _package.tasks.length,
        _package.groups.length,
      ),
      ctaLine: l10n.projShareMsgCta,
    );
  }

  Future<void> _copyMessage() async {
    final l10n = AppLocalizations.of(context);
    if (_package.tasks.isEmpty && _package.groups.isEmpty) {
      appSnack(context, l10n.projShareNothingSelected);
      return;
    }
    _recomputePayload();
    await Clipboard.setData(ClipboardData(text: _formattedMessage(l10n)));
    HapticFeedback.lightImpact();
    if (mounted) {
      appSnack(context, l10n.projShareMessageCopied);
    }
  }

  Future<void> _copyRawCode() async {
    final l10n = AppLocalizations.of(context);
    if (_package.tasks.isEmpty && _package.groups.isEmpty) {
      appSnack(context, l10n.projShareNothingSelected);
      return;
    }
    _recomputePayload();
    await Clipboard.setData(ClipboardData(text: _activeMessageCode));
    HapticFeedback.selectionClick();
    if (mounted) {
      appSnack(context, l10n.projShareCodeCopied);
    }
  }

  Future<void> _shareFile() async {
    final l10n = AppLocalizations.of(context);
    _recomputePayload();
    if (_package.tasks.isEmpty && _package.groups.isEmpty) {
      appSnack(context, l10n.projShareNothingSelected);
      return;
    }
    setState(() => _sharingFile = true);
    try {
      await ProjectShareService.shareAsFile(_package);
    } catch (_) {
      if (mounted) {
        appSnack(context, l10n.projShareFileError);
      }
    } finally {
      if (mounted) setState(() => _sharingFile = false);
    }
  }

  Future<void> _shareQrImage() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _sharingQrImage = true);
    try {
      await ProjectShareService.shareQrCardAsImage(
        boundaryKey: _qrCardKey,
        projectName: _package.projectName,
      );
    } catch (_) {
      if (mounted) {
        appSnack(context, l10n.projShareQrImageError);
      }
    } finally {
      if (mounted) setState(() => _sharingQrImage = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = widget.project.color;
    final isDark = theme.brightness == Brightness.dark;
    final canRenderQr = _package.tasks.isNotEmpty &&
        _qrCode.length <= ProjectSharePackage.maxQrPayloadChars;
    final allGroupNames = {
      ...widget.groups.map((g) => g.name),
      ...widget.project.groups.keys,
    }.toList();
    final hasPersonalMeta = (_package.authorName?.isNotEmpty ?? false) ||
        (_package.note?.isNotEmpty ?? false);

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.92,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDesignTokens.radiusSheet),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            color: theme.scaffoldBackgroundColor,
            child: AppSheetHeader(
              title: l10n.projShareSheetTitle,
              subtitle: l10n.projShareSheetSubtitle(widget.project.name),
              icon: Icons.share_rounded,
              color: accent,
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Privacy summary banner
                  InsetGroupedCard(
                    color: accent.withValues(alpha: isDark ? 0.14 : 0.08),
                    borderColor: accent.withValues(alpha: 0.22),
                    elevationShadow: false,
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        SquircleIconBadge(
                          icon: Icons.shield_outlined,
                          color: accent,
                          size: 38,
                          iconSize: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l10n.projSharePrivacyNotice(
                              _package.tasks.length,
                              _package.groups.length,
                            ),
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              height: 1.4,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Borderless iOS/Telegram grouped inputs for author & note
                  InsetGroupedCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        _GroupedTextFieldRow(
                          controller: _authorCtrl,
                          icon: Icons.person_outline_rounded,
                          accent: accent,
                          label: l10n.projShareAuthorLabel,
                          hint: l10n.projShareAuthorHint,
                          maxLength: ProjectSharePackage.maxAuthorLength,
                          maxLines: 1,
                          onChanged: (_) => _scheduleRecompute(),
                        ),
                        Divider(
                          height: 0.6,
                          thickness: 0.6,
                          indent: 56,
                          color: AppDesignTokens.hairlineColor(context),
                        ),
                        _GroupedTextFieldRow(
                          controller: _noteCtrl,
                          icon: Icons.notes_rounded,
                          accent: accent,
                          label: l10n.projShareNoteLabel,
                          hint: l10n.projShareNoteHint,
                          maxLength: ProjectSharePackage.maxNoteLength,
                          maxLines: 3,
                          onChanged: (_) => _scheduleRecompute(),
                        ),
                      ],
                    ),
                  ),

                  // Group filter toggles
                  if (allGroupNames.isNotEmpty ||
                      widget.project.generalTasks.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 4,
                        bottom: 8,
                      ),
                      child: Text(
                        l10n.projShareGroupsSection,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface.withValues(alpha: 0.72),
                        ),
                      ),
                    ),
                    InsetGroupedCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          for (var i = 0; i < allGroupNames.length; i++) ...[
                            if (i > 0)
                              Divider(
                                height: 0.6,
                                thickness: 0.6,
                                indent: 52,
                                color: AppDesignTokens.hairlineColor(context),
                              ),
                            _GroupToggleRow(
                              label: allGroupNames[i],
                              count: widget.project.groups[allGroupNames[i]]
                                      ?.length ??
                                  0,
                              selected:
                                  _selectedGroups.contains(allGroupNames[i]),
                              color: accent,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                setState(() {
                                  if (_selectedGroups
                                      .contains(allGroupNames[i])) {
                                    _selectedGroups.remove(allGroupNames[i]);
                                  } else {
                                    _selectedGroups.add(allGroupNames[i]);
                                  }
                                  _recomputePayload();
                                });
                              },
                            ),
                          ],
                          if (widget.project.generalTasks.isNotEmpty) ...[
                            if (allGroupNames.isNotEmpty)
                              Divider(
                                height: 0.6,
                                thickness: 0.6,
                                indent: 52,
                                color: AppDesignTokens.hairlineColor(context),
                              ),
                            _GroupToggleRow(
                              label: l10n.projShareGeneralTasks,
                              count: widget.project.generalTasks.length,
                              selected: _includeGeneral,
                              color: accent,
                              onTap: () {
                                HapticFeedback.selectionClick();
                                setState(() {
                                  _includeGeneral = !_includeGeneral;
                                  _recomputePayload();
                                });
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],

                  // Cloud Short Code Card (Firestore RBT-XXXXXX → ultra-clean QR)
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsetsDirectional.only(
                      start: 4,
                      bottom: 8,
                    ),
                    child: Text(
                      l10n.projCloudSectionTitle,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface.withValues(alpha: 0.72),
                      ),
                    ),
                  ),
                  InsetGroupedCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (_cloudMeta != null) ...[
                          Row(
                            children: [
                              SquircleIconBadge(
                                icon: Icons.cloud_done_rounded,
                                color: accent,
                                size: 38,
                                iconSize: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SelectableText(
                                      _cloudMeta!.shortCode,
                                      textDirection: TextDirection.ltr,
                                      style: TextStyle(
                                        fontFamily: 'monospace',
                                        fontSize: 17,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1.0,
                                        color: accent,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      [
                                        l10n.projCloudVersionBadge(
                                          _cloudMeta!.version,
                                        ),
                                        if (_cloudInstallCount != null)
                                          l10n.projCloudInstallCount(
                                            _cloudInstallCount!,
                                          ),
                                      ].join(' • '),
                                      style:
                                          theme.textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurface
                                            .withValues(alpha: 0.62),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: _copyRawCode,
                                icon: Icon(Icons.copy_rounded, color: accent),
                                tooltip: l10n.projShareCopyRawCode,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            l10n.projCloudShortCodeHint,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.65),
                            ),
                          ),
                          if (_cloudMeta!.isOwner) ...[
                            const SizedBox(height: 10),
                            Divider(
                              height: 0.6,
                              thickness: 0.6,
                              color: AppDesignTokens.hairlineColor(context),
                            ),
                            SwitchListTile.adaptive(
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                              value: _isPublicCommunity,
                              activeTrackColor: accent,
                              title: Text(
                                l10n.projCommunityPublishToggle,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              subtitle: Text(
                                l10n.projCommunityPublishDesc,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurface
                                      .withValues(alpha: 0.58),
                                ),
                              ),
                              onChanged: _togglePublicCommunity,
                            ),
                            const SizedBox(height: 6),
                            SoftActionButton(
                              label: l10n.projCloudUpdateBtn,
                              icon: Icons.cloud_upload_outlined,
                              color: accent,
                              filled: false,
                              onTap: () {
                                if (_publishingCloud) return;
                                _publishCloud();
                              },
                            ),
                          ],
                        ] else ...[
                          Text(
                            l10n.projCloudShortCodeHint,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.68),
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SoftActionButton(
                            label: l10n.projCloudCreateBtn,
                            icon: Icons.cloud_upload_rounded,
                            color: accent,
                            filled: false,
                            onTap: () {
                              if (_publishingCloud) return;
                              _publishCloud();
                            },
                          ),
                        ],
                      ],
                    ),
                  ),

                  // Telegram-style Aesthetic QR Card (capturable as PNG)
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(start: 4),
                          child: Text(
                            l10n.projShareQrTitle,
                            style: theme.textTheme.labelLarge?.copyWith(
                              fontWeight: FontWeight.w700,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.72),
                            ),
                          ),
                        ),
                      ),
                      if (hasPersonalMeta && _cloudMeta == null)
                        SelectablePill(
                          label: l10n.projShareQrCompactToggle,
                          selected: _compactQr,
                          compact: true,
                          color: accent,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() {
                              _compactQr = !_compactQr;
                              _recomputePayload();
                            });
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (canRenderQr) ...[
                    RepaintBoundary(
                      key: _qrCardKey,
                      child: _TelegramStyleQrCard(
                        qrData: _qrCode,
                        projectName: _package.projectName,
                        statsText: l10n.projShareMsgStats(
                          _package.tasks.length,
                          _package.groups.length,
                        ),
                        projectIcon: widget.project.icon,
                        accent: accent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SoftActionButton(
                      label: l10n.projShareQrShareImage,
                      icon: Icons.image_outlined,
                      color: accent,
                      filled: false,
                      onTap: () {
                        if (_sharingQrImage) return;
                        _shareQrImage();
                      },
                    ),
                  ] else
                    InsetGroupedCard(
                      padding: const EdgeInsets.symmetric(
                        vertical: 16,
                        horizontal: 14,
                      ),
                      child: Row(
                        children: [
                          SquircleIconBadge(
                            icon: Icons.qr_code_2_rounded,
                            color: accent,
                            size: 40,
                            iconSize: 22,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _package.tasks.isEmpty
                                  ? l10n.projShareNothingSelected
                                  : l10n.projShareQrTooLarge,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.72),
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Live Telegram / WhatsApp message preview bubble
                  if (_package.tasks.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: 4,
                        bottom: 8,
                      ),
                      child: Text(
                        l10n.projShareMessagePreviewTitle,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colorScheme.onSurface.withValues(alpha: 0.72),
                        ),
                      ),
                    ),
                    _MessagePreviewBubble(
                      package: _package,
                      code: _activeMessageCode,
                      headerLine: l10n.projShareMsgHeader(_package.projectName),
                      authorLine: _package.authorName != null
                          ? l10n.projImportByAuthor(_package.authorName!)
                          : null,
                      statsLine: l10n.projShareMsgStats(
                        _package.tasks.length,
                        _package.groups.length,
                      ),
                      ctaLine: l10n.projShareMsgCta,
                      accent: accent,
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Sticky bottom actions
          Container(
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              border: Border(
                top: BorderSide(
                  color: AppDesignTokens.hairlineColor(context),
                  width: AppDesignTokens.hairline,
                ),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SoftActionButton(
                      label: l10n.projShareCopyMessage,
                      icon: Icons.send_rounded,
                      color: accent,
                      filled: true,
                      onTap: _copyMessage,
                    ),
                    const SizedBox(height: 8),
                    SoftActionButton(
                      label: l10n.projShareAsFile,
                      icon: Icons.upload_file_rounded,
                      color: accent,
                      filled: false,
                      onTap: () {
                        if (_sharingFile) return;
                        _shareFile();
                      },
                    ),
                    Center(
                      child: TextButton(
                        onPressed: _copyRawCode,
                        style: TextButton.styleFrom(
                          foregroundColor:
                              colorScheme.onSurface.withValues(alpha: 0.62),
                          visualDensity: VisualDensity.compact,
                        ),
                        child: Text(
                          l10n.projShareCopyRawCode,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupedTextFieldRow extends StatelessWidget {
  const _GroupedTextFieldRow({
    required this.controller,
    required this.icon,
    required this.accent,
    required this.label,
    required this.hint,
    required this.maxLength,
    required this.maxLines,
    required this.onChanged,
  });

  final TextEditingController controller;
  final IconData icon;
  final Color accent;
  final String label;
  final String hint;
  final int maxLength;
  final int maxLines;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        crossAxisAlignment:
            maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.only(top: maxLines > 1 ? 6 : 0),
            child: SquircleIconBadge(
              icon: icon,
              color: accent,
              size: 32,
              iconSize: 17,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.56),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextField(
                  controller: controller,
                  maxLength: maxLength,
                  maxLines: maxLines,
                  minLines: 1,
                  onChanged: onChanged,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: hint,
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.36),
                      fontWeight: FontWeight.w400,
                    ),
                    filled: false,
                    fillColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    counterText: '',
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TelegramStyleQrCard extends StatefulWidget {
  const _TelegramStyleQrCard({
    required this.qrData,
    required this.projectName,
    required this.statsText,
    required this.projectIcon,
    required this.accent,
  });

  final String qrData;
  final String projectName;
  final String statsText;
  final IconData projectIcon;
  final Color accent;

  @override
  State<_TelegramStyleQrCard> createState() => _TelegramStyleQrCardState();
}

class _TelegramStyleQrCardState extends State<_TelegramStyleQrCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _auraCtrl;
  bool _animationsDisabled = false;

  @override
  void initState() {
    super.initState();
    _auraCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disabled = MediaQuery.disableAnimationsOf(context);
    if (disabled != _animationsDisabled) {
      _animationsDisabled = disabled;
      if (disabled) {
        _auraCtrl.stop();
        _auraCtrl.value = 0.5;
      } else if (!_auraCtrl.isAnimating) {
        _auraCtrl.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _auraCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    final hsl = HSLColor.fromColor(accent);
    final darker =
        hsl.withLightness((hsl.lightness - 0.14).clamp(0.18, 0.50)).toColor();
    final warmer =
        hsl.withHue((hsl.hue + 18) % 360).withLightness(0.58).toColor();

    return AnimatedBuilder(
      animation: _auraCtrl,
      builder: (context, child) {
        final t = Curves.easeInOutSine.transform(_auraCtrl.value);
        final pulse = 0.96 + (t * 0.08);
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(-1.0 + t * 0.8, -1.0),
              end: Alignment(1.0 - t * 0.6, 1.0),
              colors: [
                Color.lerp(
                  accent.withValues(alpha: 0.14),
                  warmer.withValues(alpha: 0.22),
                  t,
                )!,
                Color.lerp(
                  darker.withValues(alpha: 0.22),
                  accent.withValues(alpha: 0.14),
                  t,
                )!,
              ],
            ),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: accent.withValues(alpha: 0.18 + t * 0.14),
              width: 0.9,
            ),
            boxShadow: [
              BoxShadow(
                color: accent.withValues(alpha: 0.08 + t * 0.08),
                blurRadius: 18 + t * 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.14 + t * 0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                // Fixed dimensions so updating tasks/groups never causes the
                // card height or QR frame size to jump around.
                child: SizedBox(
                  width: 200,
                  height: 200,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 260),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeInCubic,
                        transitionBuilder: (child, anim) => FadeTransition(
                          opacity: anim,
                          child: ScaleTransition(
                            scale: Tween<double>(begin: 0.95, end: 1.0)
                                .animate(anim),
                            child: child,
                          ),
                        ),
                        child: QrImageView(
                          key: ValueKey(widget.qrData),
                          data: widget.qrData,
                          version: QrVersions.auto,
                          size: 200,
                          gapless: false,
                          backgroundColor: Colors.white,
                          errorCorrectionLevel: QrErrorCorrectLevel.L,
                          eyeStyle: QrEyeStyle(
                            eyeShape: QrEyeShape.circle,
                            color: darker,
                          ),
                          dataModuleStyle: QrDataModuleStyle(
                            dataModuleShape: QrDataModuleShape.circle,
                            color: accent,
                          ),
                        ),
                      ),
                      // Softly breathing centered project icon badge
                      Transform.scale(
                        scale: _animationsDisabled ? 1.0 : pulse,
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.22),
                                blurRadius: 8 + t * 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(3),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [accent, darker],
                              ),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              widget.projectIcon,
                              color: Colors.white,
                              size: 19,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              child!,
            ],
          ),
        );
      },
      child: Column(
        children: [
          const SizedBox(height: 14),
          Text(
            widget.projectName,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: darker,
              letterSpacing: -0.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.78),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              widget.statsText,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: darker,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessagePreviewBubble extends StatelessWidget {
  const _MessagePreviewBubble({
    required this.package,
    required this.code,
    required this.headerLine,
    required this.authorLine,
    required this.statsLine,
    required this.ctaLine,
    required this.accent,
  });

  final ProjectSharePackage package;
  final String code;
  final String headerLine;
  final String? authorLine;
  final String statsLine;
  final String ctaLine;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final previewCode = code.length > 52
        ? '${code.substring(0, 40)}…${code.substring(code.length - 8)}'
        : code;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:
            isDark ? const Color(0xFF1A2938) : accent.withValues(alpha: 0.07),
        borderRadius: const BorderRadiusDirectional.only(
          topStart: Radius.circular(18),
          topEnd: Radius.circular(18),
          bottomEnd: Radius.circular(18),
          bottomStart: Radius.circular(6),
        ),
        border: Border.all(
          color: accent.withValues(alpha: isDark ? 0.25 : 0.16),
          width: 0.7,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📌 $headerLine',
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          if (authorLine != null) ...[
            const SizedBox(height: 2),
            Text(
              '👤 $authorLine',
              style: theme.textTheme.bodySmall,
            ),
          ],
          if (package.note != null && package.note!.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              '📝 ${package.note!}',
              style: theme.textTheme.bodySmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 2),
          Text(
            '📦 $statsLine',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Text(
            ctaLine,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.35)
                  : Colors.white.withValues(alpha: 0.85),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: accent.withValues(alpha: 0.18),
                width: 0.6,
              ),
            ),
            child: Text(
              previewCode,
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontFamily: 'monospace',
                fontSize: 11,
                color: accent,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupToggleRow extends StatelessWidget {
  const _GroupToggleRow({
    required this.label,
    required this.count,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            CircularCheckToggle(
              checked: selected,
              color: color,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
