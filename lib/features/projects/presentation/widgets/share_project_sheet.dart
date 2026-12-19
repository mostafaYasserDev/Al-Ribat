import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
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
  late final Set<String> _selectedGroups;
  late bool _includeGeneral;
  bool _sharingFile = false;

  @override
  void initState() {
    super.initState();
    _selectedGroups = {
      ...widget.groups.map((g) => g.name),
      ...widget.project.groups.keys,
    };
    _includeGeneral = widget.project.generalTasks.isNotEmpty;
  }

  @override
  void dispose() {
    _authorCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  List<ActivityItem> get _allProjectTasks => [
        for (final list in widget.project.groups.values) ...list,
        ...widget.project.generalTasks,
      ];

  ProjectSharePackage _buildPackage() {
    final allGroups = <ProjectGroupInfo>[
      ...widget.groups,
      for (final gName in widget.project.groups.keys)
        if (!widget.groups.any((g) => g.name == gName))
          ProjectGroupInfo(name: gName),
    ];

    return ProjectSharePackage.fromProject(
      projectName: widget.project.name,
      projectInfo: widget.projectInfo,
      groups: allGroups,
      tasks: _allProjectTasks,
      includedGroups: _selectedGroups,
      includeGeneralTasks: _includeGeneral,
      authorName: _authorCtrl.text,
      note: _noteCtrl.text,
    );
  }

  Future<void> _shareFile(ProjectSharePackage pkg) async {
    final l10n = AppLocalizations.of(context);
    if (pkg.tasks.isEmpty && pkg.groups.isEmpty) {
      appSnack(context, l10n.projShareNothingSelected);
      return;
    }
    setState(() => _sharingFile = true);
    try {
      await ProjectShareService.shareAsFile(pkg);
    } catch (_) {
      if (mounted) {
        appSnack(context, l10n.projShareFileError);
      }
    } finally {
      if (mounted) setState(() => _sharingFile = false);
    }
  }

  Future<void> _copyCode(String code) async {
    final l10n = AppLocalizations.of(context);
    await Clipboard.setData(ClipboardData(text: code));
    HapticFeedback.lightImpact();
    if (mounted) {
      appSnack(context, l10n.projShareCodeCopied);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent = widget.project.color;
    final isDark = theme.brightness == Brightness.dark;
    final pkg = _buildPackage();
    final compressedCode = ProjectShareCodec.encodeToCode(pkg);
    final canRenderQr = pkg.tasks.isNotEmpty &&
        compressedCode.length <= ProjectSharePackage.maxQrPayloadChars;
    final allGroupNames = {
      ...widget.groups.map((g) => g.name),
      ...widget.project.groups.keys,
    }.toList();

    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.90,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDesignTokens.radiusSheet),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppSheetHeader(
            title: l10n.projShareSheetTitle,
            subtitle: l10n.projShareSheetSubtitle(widget.project.name),
            icon: Icons.share_rounded,
            color: accent,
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
                              pkg.tasks.length,
                              pkg.groups.length,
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

                  // Optional author & note
                  InsetGroupedCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: _authorCtrl,
                          maxLength: ProjectSharePackage.maxAuthorLength,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            labelText: l10n.projShareAuthorLabel,
                            hintText: l10n.projShareAuthorHint,
                            counterText: '',
                            isDense: true,
                            border: const OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _noteCtrl,
                          maxLength: ProjectSharePackage.maxNoteLength,
                          maxLines: 2,
                          onChanged: (_) => setState(() {}),
                          decoration: InputDecoration(
                            labelText: l10n.projShareNoteLabel,
                            hintText: l10n.projShareNoteHint,
                            counterText: '',
                            isDense: true,
                            border: const OutlineInputBorder(),
                          ),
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
                                setState(
                                  () => _includeGeneral = !_includeGeneral,
                                );
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],

                  // QR Code preview
                  const SizedBox(height: 14),
                  InsetGroupedCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.qr_code_2_rounded,
                              size: 18,
                              color: accent,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              l10n.projShareQrTitle,
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (canRenderQr)
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Colors.black.withValues(alpha: 0.08),
                              ),
                            ),
                            child: QrImageView(
                              data: compressedCode,
                              version: QrVersions.auto,
                              size: 190,
                              backgroundColor: Colors.white,
                              errorCorrectionLevel: QrErrorCorrectLevel.L,
                            ),
                          )
                        else
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 8,
                            ),
                            child: Text(
                              pkg.tasks.isEmpty
                                  ? l10n.projShareNothingSelected
                                  : l10n.projShareQrTooLarge,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.65),
                                height: 1.4,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Sticky bottom actions
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SoftActionButton(
                    label: l10n.projShareAsFile,
                    icon: Icons.upload_file_rounded,
                    color: accent,
                    filled: true,
                    onTap: () {
                      if (_sharingFile) return;
                      _shareFile(pkg);
                    },
                  ),
                  const SizedBox(height: 8),
                  SoftActionButton(
                    label: l10n.projShareCopyCode,
                    icon: Icons.copy_rounded,
                    color: accent,
                    filled: false,
                    onTap: () {
                      if (pkg.tasks.isEmpty && pkg.groups.isEmpty) {
                        appSnack(context, l10n.projShareNothingSelected);
                        return;
                      }
                      _copyCode(compressedCode);
                    },
                  ),
                ],
              ),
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
