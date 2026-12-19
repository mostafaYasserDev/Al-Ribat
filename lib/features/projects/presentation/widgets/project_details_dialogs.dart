import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../data/project_metadata_service.dart';

class ProjectDetailsDialogs {
  static Future<T?> _showApplePopup<T>(
    BuildContext context, {
    required WidgetBuilder builder,
  }) {
    final l10n = AppLocalizations.of(context);
    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: true,
      barrierLabel: l10n.brainDumpCloseTooltip,
      barrierColor: Colors.black.withValues(alpha: 0.42),
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (dialogCtx, _, __) => builder(dialogCtx),
      transitionBuilder: (_, animation, __, dialogChild) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.93, end: 1.0).animate(curved),
            child: dialogChild,
          ),
        );
      },
    );
  }

  static Future<void> showAddGroup(
    BuildContext context,
    WidgetRef ref,
    String projectName,
    VoidCallback onRefresh,
  ) {
    return _showApplePopup<void>(
      context,
      builder: (_) => _AddGroupDialogBody(
        projectName: projectName,
        ref: ref,
        onRefresh: onRefresh,
      ),
    );
  }

  /// Shows a rename dialog and returns the new project name if renamed.
  static Future<String?> showRename(
    BuildContext context,
    WidgetRef ref,
    String oldName,
  ) {
    return _showApplePopup<String>(
      context,
      builder: (_) => _RenameProjectDialogBody(
        oldName: oldName,
        ref: ref,
      ),
    );
  }

  /// Shows delete options for a project (keep tasks as general OR delete tasks too).
  /// Returns `true` if the project was deleted.
  static Future<bool> showDelete(
    BuildContext context,
    WidgetRef ref,
    String projectName,
  ) async {
    final deleted = await _showApplePopup<bool>(
      context,
      builder: (_) => _DeleteProjectDialogBody(
        projectName: projectName,
        ref: ref,
      ),
    );
    return deleted == true;
  }
}

class _AddGroupDialogBody extends StatefulWidget {
  const _AddGroupDialogBody({
    required this.projectName,
    required this.ref,
    required this.onRefresh,
  });

  final String projectName;
  final WidgetRef ref;
  final VoidCallback onRefresh;

  @override
  State<_AddGroupDialogBody> createState() => _AddGroupDialogBodyState();
}

class _AddGroupDialogBodyState extends State<_AddGroupDialogBody> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final g = _nameCtrl.text.trim();
    final desc = _descCtrl.text.trim();
    if (g.isEmpty || _saving) return;
    setState(() => _saving = true);
    try {
      await ProjectGroupsService.saveGroup(
        widget.projectName,
        g,
        desc.isEmpty ? null : desc,
      );
      widget.ref.read(projectsMetadataRevisionProvider.notifier).state++;
      HapticFeedback.selectionClick();
      if (!mounted) return;
      Navigator.pop(context);
      widget.onRefresh();
    } catch (e) {
      if (mounted) appError(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Material(
              color: cardBg,
              borderRadius: BorderRadius.circular(24),
              clipBehavior: Clip.antiAlias,
              elevation: 16,
              shadowColor: Colors.black.withValues(alpha: 0.25),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary
                                .withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.bookmark_add_rounded,
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.projectGroupAddTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _nameCtrl,
                      autofocus: true,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: l10n.projectGroupNameLabel,
                        hintText: l10n.projectGroupNameHint,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _descCtrl,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        labelText: l10n.projectGroupDescLabel,
                        hintText: l10n.projectGroupDescHint,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed:
                                _saving ? null : () => Navigator.pop(context),
                            child: Text(l10n.actionCancel),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: _saving ? null : _submit,
                            child: Text(
                              _saving
                                  ? l10n.projectGroupAdding
                                  : l10n.projectGroupAddBtn,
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
    );
  }
}

class _RenameProjectDialogBody extends StatefulWidget {
  const _RenameProjectDialogBody({
    required this.oldName,
    required this.ref,
  });

  final String oldName;
  final WidgetRef ref;

  @override
  State<_RenameProjectDialogBody> createState() =>
      _RenameProjectDialogBodyState();
}

class _RenameProjectDialogBodyState extends State<_RenameProjectDialogBody> {
  late final TextEditingController _ctrl;
  String? _errorText;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.oldName);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final newName = _ctrl.text.trim();
    if (newName.isEmpty) {
      setState(() => _errorText = l10n.projectRenameEmptyErr);
      return;
    }
    if (newName == widget.oldName.trim()) {
      Navigator.pop(context);
      return;
    }

    final existingNames = <String>{
      ...ProjectGroupsService.getAllProjectNames().map((e) => e.trim()),
      for (final a in widget.ref.read(activitiesProvider).valueOrNull ?? [])
        if ((a.projectName ?? '').trim().isNotEmpty) a.projectName!.trim(),
    };
    if (existingNames.contains(newName)) {
      setState(() => _errorText = l10n.projectRenameDuplicateErr);
      return;
    }

    setState(() {
      _saving = true;
      _errorText = null;
    });
    try {
      await widget.ref
          .read(activitiesProvider.notifier)
          .renameProject(widget.oldName, newName);
      HapticFeedback.mediumImpact();
      if (!mounted) return;
      Navigator.pop<String>(context, newName);
    } catch (e) {
      if (mounted) {
        setState(() => _errorText = l10n.projectRenameFailedErr);
        appError(context, e);
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            24,
            24,
            MediaQuery.viewInsetsOf(context).bottom + 24,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Material(
              color: cardBg,
              borderRadius: BorderRadius.circular(24),
              clipBehavior: Clip.antiAlias,
              elevation: 16,
              shadowColor: Colors.black.withValues(alpha: 0.25),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.projectRenameTitle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _ctrl,
                      autofocus: true,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        labelText: l10n.projectRenameNewLabel,
                        errorText: _errorText,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed:
                                _saving ? null : () => Navigator.pop(context),
                            child: Text(l10n.actionCancel),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          flex: 2,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: _saving ? null : _submit,
                            child: Text(
                              _saving
                                  ? l10n.projectRenameSaving
                                  : l10n.brainDumpBtnSave,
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
    );
  }
}

class _DeleteProjectDialogBody extends StatefulWidget {
  const _DeleteProjectDialogBody({
    required this.projectName,
    required this.ref,
  });

  final String projectName;
  final WidgetRef ref;

  @override
  State<_DeleteProjectDialogBody> createState() =>
      _DeleteProjectDialogBodyState();
}

class _DeleteProjectDialogBodyState extends State<_DeleteProjectDialogBody> {
  bool _deleting = false;

  Future<void> _delete({required bool deleteActivities}) async {
    if (_deleting) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _deleting = true);
    final messenger = ScaffoldMessenger.maybeOf(context);
    try {
      await widget.ref.read(activitiesProvider.notifier).deleteProject(
            widget.projectName,
            deleteActivities: deleteActivities,
          );
      HapticFeedback.mediumImpact();
      if (!mounted) return;
      Navigator.pop<bool>(context, true);
      messenger?.showSnackBar(
        SnackBar(
          content: Text(
            deleteActivities
                ? l10n.projectDeleteWithTasksDone
                : l10n.projectDeleteKeepTasksDone,
          ),
        ),
      );
    } catch (e) {
      if (mounted) appError(context, e);
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final cardBg = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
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
                      l10n.projectDeleteTitle(widget.projectName),
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.projectDeleteChooseMsg,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            theme.colorScheme.onSurface.withValues(alpha: 0.65),
                      ),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.tonalIcon(
                      onPressed: _deleting
                          ? null
                          : () => _delete(deleteActivities: false),
                      icon: const Icon(Icons.link_off_rounded, size: 19),
                      label: Text(
                        l10n.projectDeleteKeepTasksBtn,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    FilledButton.icon(
                      onPressed: _deleting
                          ? null
                          : () => _delete(deleteActivities: true),
                      icon: const Icon(Icons.delete_outline_rounded, size: 19),
                      label: Text(
                        _deleting
                            ? l10n.projectDeleteDeleting
                            : l10n.projectDeleteAllTasksBtn,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor:
                            const Color(0xFFFF3B30).withValues(alpha: 0.14),
                        foregroundColor: const Color(0xFFFF3B30),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: _deleting
                          ? null
                          : () => Navigator.pop(context, false),
                      child: Text(l10n.actionCancel),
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
