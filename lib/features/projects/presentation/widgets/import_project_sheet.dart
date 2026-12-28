import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/activities/domain/activity_item.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../data/cloud_project_share_service.dart';
import '../../data/project_metadata_service.dart';
import '../../data/project_share_service.dart';
import '../../domain/project_share_package.dart';

class ImportProjectSheet extends ConsumerStatefulWidget {
  const ImportProjectSheet({super.key, this.initialPackage});

  final ProjectSharePackage? initialPackage;

  static Future<void> open(
    BuildContext context, {
    ProjectSharePackage? initialPackage,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ImportProjectSheet(initialPackage: initialPackage),
    );
  }

  @override
  ConsumerState<ImportProjectSheet> createState() => _ImportProjectSheetState();
}

class _ImportProjectSheetState extends ConsumerState<ImportProjectSheet> {
  final _codeCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();

  ProjectSharePackage? _package;
  String? _loadedCloudShortCode;
  int _loadedCloudVersion = 1;
  Set<int> _selectedTaskIndices = {};
  ShareImportConflictMode _conflictMode = ShareImportConflictMode.createCopy;
  String? _errorMessage;
  bool _loading = false;
  bool _installing = false;

  late final Set<String> _existingProjectNamesLower;

  @override
  void initState() {
    super.initState();
    final names = ProjectGroupsService.getAllProjectNames().toSet();
    final acts =
        ref.read(activitiesProvider).valueOrNull ?? const <ActivityItem>[];
    for (final a in acts) {
      final p = a.projectName?.trim();
      if (p != null && p.isNotEmpty) names.add(p);
    }
    _existingProjectNamesLower =
        names.map((e) => e.trim().toLowerCase()).toSet();

    if (widget.initialPackage != null) {
      _setLoadedPackage(widget.initialPackage!);
    }
  }

  @override
  void dispose() {
    _codeCtrl.dispose();
    _nameCtrl.dispose();
    super.dispose();
  }

  void _setLoadedPackage(ProjectSharePackage pkg) {
    _package = pkg;
    _nameCtrl.text = pkg.projectName;
    _selectedTaskIndices = {
      for (var i = 0; i < pkg.tasks.length; i++) i,
    };
    _conflictMode = ShareImportConflictMode.createCopy;
    _errorMessage = null;
  }

  bool get _hasNameConflict {
    final name = _nameCtrl.text.trim().toLowerCase();
    return name.isNotEmpty && _existingProjectNamesLower.contains(name);
  }

  String _mapError(AppLocalizations l10n, ShareValidationException err) {
    return switch (err.code) {
      ShareValidationErrorCode.emptyInput => l10n.projImportErrEmpty,
      ShareValidationErrorCode.payloadTooLarge => l10n.projImportErrTooLarge,
      ShareValidationErrorCode.unsupportedVersion => l10n.projImportErrVersion,
      ShareValidationErrorCode.corruptedChecksum => l10n.projImportErrChecksum,
      ShareValidationErrorCode.tooManyGroups ||
      ShareValidationErrorCode.tooManyTasks =>
        l10n.projImportErrTooMany,
      ShareValidationErrorCode.invalidPrefix ||
      ShareValidationErrorCode.invalidEncoding ||
      ShareValidationErrorCode.invalidFormat ||
      ShareValidationErrorCode.invalidField =>
        l10n.projImportErrInvalid,
    };
  }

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

  Future<void> _pickFile() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    try {
      final pkg = await ProjectShareService.pickAndDecodeFile();
      if (!mounted) return;
      if (pkg != null) {
        setState(() => _setLoadedPackage(pkg));
      }
    } on ShareValidationException catch (e) {
      if (mounted) {
        setState(() => _errorMessage = _mapError(l10n, e));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = l10n.projImportErrInvalid);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim() ?? '';
    if (text.isEmpty || !mounted) return;
    _codeCtrl.text = text;
    await _previewFromCode();
  }

  Future<void> _previewFromCode() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _loading = true;
      _errorMessage = null;
      _loadedCloudShortCode = null;
    });
    try {
      final raw = _codeCtrl.text;
      final trimmed = raw.trimLeft();
      final looksLikeJson = trimmed.startsWith('{');
      final shortCode =
          looksLikeJson ? null : ProjectShareCodec.extractShortCode(raw);
      if (shortCode != null && !raw.contains(ProjectSharePackage.codePrefix)) {
        final cloud =
            await CloudProjectShareService.fetchByShortCode(shortCode);
        if (!mounted) return;
        setState(() {
          _loadedCloudShortCode = cloud.shortCode;
          _loadedCloudVersion = cloud.version;
          _setLoadedPackage(cloud.package);
        });
        return;
      }

      final pkg = await ProjectShareCodec.decodeAny(raw);
      if (!mounted) return;
      setState(() => _setLoadedPackage(pkg));
    } on CloudShareException catch (e) {
      if (mounted) {
        setState(() => _errorMessage = _mapCloudError(l10n, e));
      }
    } on ShareValidationException catch (e) {
      if (mounted) {
        setState(() => _errorMessage = _mapError(l10n, e));
      }
    } catch (_) {
      if (mounted) {
        setState(() => _errorMessage = l10n.projImportErrInvalid);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _install() async {
    final pkg = _package;
    if (pkg == null) return;
    final l10n = AppLocalizations.of(context);
    if (_selectedTaskIndices.isEmpty && pkg.tasks.isNotEmpty) {
      appSnack(context, l10n.projImportNoTasksSelected);
      return;
    }

    setState(() => _installing = true);
    try {
      final result = await ProjectShareService.installPackage(
        ref: ref,
        package: pkg,
        targetProjectName: _nameCtrl.text,
        selectedTaskIndices: _selectedTaskIndices,
        conflictMode: _conflictMode,
      );

      final cloudCode = _loadedCloudShortCode;
      if (cloudCode != null) {
        await ProjectGroupsService.saveShareMeta(
          result.projectName,
          ProjectShareMeta(
            shortCode: cloudCode,
            isOwner: false,
            version: _loadedCloudVersion,
          ),
        );
        // Best-effort anonymous install count increment.
        CloudProjectShareService.incrementInstallCount(cloudCode);
      }

      if (!mounted) return;
      final activitiesNotifier = ref.read(activitiesProvider.notifier);
      final metaRevisionNotifier =
          ref.read(projectsMetadataRevisionProvider.notifier);
      final nav = Navigator.of(context);
      final messengerContext = nav.context;
      nav.pop();

      final msg = result.createdNewProject
          ? l10n.projImportSuccess(
              result.projectName,
              result.addedTaskIds.length,
            )
          : l10n.projImportMergeSuccess(
              result.addedTaskIds.length,
              result.projectName,
            );

      if (!messengerContext.mounted) return;
      appSnack(
        messengerContext,
        msg,
        actionLabel: l10n.actionUndo,
        onAction: () async {
          for (final id in result.addedTaskIds) {
            await activitiesNotifier.deleteActivity(id);
          }
          for (final g in result.addedGroupNames) {
            await ProjectGroupsService.deleteGroup(result.projectName, g);
          }
          if (result.createdNewProject) {
            await ProjectGroupsService.deleteProjectMeta(result.projectName);
          }
          metaRevisionNotifier.state++;
          if (messengerContext.mounted) {
            appSnack(messengerContext, l10n.projImportUndone);
          }
        },
      );
    } catch (e) {
      if (mounted) {
        appSnack(context, AppFailure.from(e).userMessage);
      }
    } finally {
      if (mounted) setState(() => _installing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final pkg = _package;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.90,
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDesignTokens.radiusSheet),
        ),
      ),
      child: AnimatedSwitcher(
        duration: AppDesignTokens.normal,
        child: pkg == null
            ? _buildInputStep(context, l10n)
            : _buildPreviewStep(context, l10n, pkg),
      ),
    );
  }

  Widget _buildInputStep(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final primary = colorScheme.primary;

    return Column(
      key: const ValueKey('import_input_step'),
      mainAxisSize: MainAxisSize.min,
      children: [
        AppSheetHeader(
          title: l10n.projImportSheetTitle,
          subtitle: l10n.projImportSheetSubtitle,
          icon: Icons.download_rounded,
          color: primary,
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SoftActionButton(
                  label: l10n.projImportPickFile,
                  icon: Icons.folder_open_rounded,
                  color: primary,
                  filled: true,
                  onTap: () {
                    if (_loading) return;
                    _pickFile();
                  },
                ),
                const SizedBox(height: 16),
                InsetGroupedCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.projImportPasteCodeLabel,
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          SelectablePill(
                            label: l10n.projImportFromClipboard,
                            selected: false,
                            compact: true,
                            icon: Icons.content_paste_rounded,
                            color: primary,
                            onTap: _pasteFromClipboard,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest
                              .withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          controller: _codeCtrl,
                          maxLines: 4,
                          minLines: 3,
                          textDirection: TextDirection.ltr,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12.5,
                          ),
                          decoration: InputDecoration(
                            hintText: l10n.projImportPasteMessageHint,
                            filled: false,
                            fillColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      SoftActionButton(
                        label: l10n.projImportPreviewBtn,
                        icon: Icons.visibility_outlined,
                        color: primary,
                        filled: false,
                        onTap: () {
                          if (_loading) return;
                          _previewFromCode();
                        },
                      ),
                    ],
                  ),
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: 12),
                  InsetGroupedCard(
                    color: const Color(0xFFFF3B30).withValues(alpha: 0.10),
                    borderColor:
                        const Color(0xFFFF3B30).withValues(alpha: 0.25),
                    elevationShadow: false,
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.error_outline_rounded,
                          color: Color(0xFFFF3B30),
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: const Color(0xFFFF3B30),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
        const SafeArea(top: false, child: SizedBox(height: 8)),
      ],
    );
  }

  Widget _buildPreviewStep(
    BuildContext context,
    AppLocalizations l10n,
    ProjectSharePackage pkg,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final parsedColor = AppIcons.parseColor(pkg.colorHex);
    final accent = parsedColor ?? colorScheme.primary;
    final icon = AppIcons.getIconData(pkg.iconName);
    final hasOnceTask =
        pkg.tasks.any((t) => t.repetition == ActivityRepetition.once);

    return Column(
      key: const ValueKey('import_preview_step'),
      mainAxisSize: MainAxisSize.min,
      children: [
        AppSheetHeader(
          title: pkg.projectName,
          subtitle: pkg.authorName != null
              ? l10n.projImportByAuthor(pkg.authorName!)
              : l10n.projImportSheetTitle,
          icon: icon,
          color: accent,
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (pkg.projectDescription != null || pkg.note != null) ...[
                  InsetGroupedCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (pkg.projectDescription != null)
                          Text(
                            pkg.projectDescription!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.4,
                            ),
                          ),
                        if (pkg.projectDescription != null && pkg.note != null)
                          const SizedBox(height: 8),
                        if (pkg.note != null)
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.format_quote_rounded,
                                  size: 16,
                                  color: accent,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    pkg.note!,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // Editable target project name + conflict resolution
                InsetGroupedCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _nameCtrl,
                        maxLength: ProjectSharePackage.maxNameLength,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          labelText: l10n.projImportNameLabel,
                          counterText: '',
                          isDense: true,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      if (_hasNameConflict) ...[
                        const SizedBox(height: 12),
                        Text(
                          l10n.projImportConflictTitle,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFFFF9500),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            SelectablePill(
                              label: l10n.projImportConflictCopy,
                              selected: _conflictMode ==
                                  ShareImportConflictMode.createCopy,
                              color: accent,
                              onTap: () => setState(
                                () => _conflictMode =
                                    ShareImportConflictMode.createCopy,
                              ),
                            ),
                            SelectablePill(
                              label: l10n.projImportConflictMerge,
                              selected: _conflictMode ==
                                  ShareImportConflictMode.mergeIntoExisting,
                              color: accent,
                              onTap: () => setState(
                                () => _conflictMode =
                                    ShareImportConflictMode.mergeIntoExisting,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),

                if (hasOnceTask) ...[
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Row(
                      children: [
                        Icon(
                          Icons.event_available_rounded,
                          size: 16,
                          color: accent,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            l10n.projImportOnceDateHint,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.68),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                // Task selection list
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: 4,
                    bottom: 8,
                  ),
                  child: Text(
                    l10n.projImportSelectTasksTitle(
                      _selectedTaskIndices.length,
                      pkg.tasks.length,
                    ),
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
                      for (var i = 0; i < pkg.tasks.length; i++) ...[
                        if (i > 0)
                          Divider(
                            height: 0.6,
                            thickness: 0.6,
                            indent: 52,
                            color: AppDesignTokens.hairlineColor(context),
                          ),
                        _TaskSelectRow(
                          task: pkg.tasks[i],
                          selected: _selectedTaskIndices.contains(i),
                          color: accent,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() {
                              if (_selectedTaskIndices.contains(i)) {
                                _selectedTaskIndices.remove(i);
                              } else {
                                _selectedTaskIndices.add(i);
                              }
                            });
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Row(
              children: [
                if (widget.initialPackage == null) ...[
                  Expanded(
                    flex: 1,
                    child: SoftActionButton(
                      label: l10n.projImportBackBtn,
                      color: colorScheme.onSurface.withValues(alpha: 0.7),
                      filled: false,
                      onTap: () {
                        if (_installing) return;
                        setState(() => _package = null);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  flex: 2,
                  child: SoftActionButton(
                    label: l10n.projImportInstallBtn(
                      _selectedTaskIndices.length,
                    ),
                    icon: Icons.check_circle_outline_rounded,
                    color: accent,
                    filled: true,
                    onTap: () {
                      if (_installing) return;
                      _install();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TaskSelectRow extends StatelessWidget {
  const _TaskSelectRow({
    required this.task,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final SharedTaskEntry task;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subtitleParts = <String>[
      if (task.groupName != null && task.groupName!.isNotEmpty) task.groupName!,
      if (task.isMeasurable && task.targetGoal != null)
        '${task.targetGoal!.toStringAsFixed(task.targetGoal! % 1 == 0 ? 0 : 1)}${task.goalUnit != null ? ' ${task.goalUnit}' : ''}',
    ];

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            CircularCheckToggle(
              checked: selected,
              color: color,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitleParts.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitleParts.join(' • '),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.58),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
