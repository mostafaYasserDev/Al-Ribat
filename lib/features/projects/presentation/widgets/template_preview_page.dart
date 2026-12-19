import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'project_templates_catalog.dart';

/// Spacious, calm preview & customization page opened when tapping any
/// starter template from [ProjectTemplatesSheet].
class TemplatePreviewPage extends StatefulWidget {
  const TemplatePreviewPage({
    super.key,
    required this.template,
    required this.onCreate,
  });

  final ProjectStarterTemplate template;
  final ValueChanged<ProjectTemplateSelection> onCreate;

  @override
  State<TemplatePreviewPage> createState() => _TemplatePreviewPageState();
}

class _TemplatePreviewPageState extends State<TemplatePreviewPage> {
  late final TextEditingController _titleController;
  bool _includeGroupsAndTasks = true;
  late Map<String, Set<String>> _selectedTasksByGroup;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.template.title);
    _selectedTasksByGroup = {
      for (final entry in widget.template.groups.entries)
        entry.key: Set<String>.from(entry.value),
    };
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  int get _selectedCount {
    if (!_includeGroupsAndTasks) return 0;
    return _selectedTasksByGroup.values
        .fold<int>(0, (s, set) => s + set.length);
  }

  int get _totalCount => widget.template.totalTasksCount;

  void _toggleAll() {
    HapticFeedback.selectionClick();
    final selectAll = _selectedCount < _totalCount;
    setState(() {
      _includeGroupsAndTasks = true;
      for (final entry in widget.template.groups.entries) {
        _selectedTasksByGroup[entry.key] =
            selectAll ? Set<String>.from(entry.value) : <String>{};
      }
    });
  }

  void _toggleTask(String group, String task) {
    HapticFeedback.selectionClick();
    setState(() {
      final set = _selectedTasksByGroup.putIfAbsent(group, () => <String>{});
      if (set.contains(task)) {
        set.remove(task);
      } else {
        set.add(task);
      }
    });
  }

  void _submit() {
    final title = _titleController.text.trim().isEmpty
        ? widget.template.title
        : _titleController.text.trim();
    final Map<String, List<String>> finalGroups;
    if (!_includeGroupsAndTasks) {
      finalGroups = const {};
    } else {
      finalGroups = <String, List<String>>{};
      for (final entry in widget.template.groups.entries) {
        final kept = entry.value
            .where((task) =>
                _selectedTasksByGroup[entry.key]?.contains(task) ?? false)
            .toList();
        if (kept.isNotEmpty) {
          finalGroups[entry.key] = kept;
        }
      }
    }

    HapticFeedback.mediumImpact();
    widget.onCreate(
      ProjectTemplateSelection(
        title: title,
        description: widget.template.description,
        colorHex: widget.template.colorHex,
        iconName: widget.template.iconName,
        groups: finalGroups,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final accent =
        AppIcons.parseColor(widget.template.colorHex) ?? colorScheme.primary;
    final selectedCount = _selectedCount;
    final allSelected = selectedCount == _totalCount && _totalCount > 0;
    final createLabel = selectedCount == 0
        ? l10n.projTplCreateEmpty
        : l10n.projTplCreateSelected(selectedCount);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          title: Text(
            widget.template.title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.6),
            child: Container(
              height: 0.6,
              color: AppDesignTokens.hairlineColor(context),
            ),
          ),
        ),
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              10,
              16,
              MediaQuery.of(context).viewInsets.bottom + 14,
            ),
            child: Material(
              color: accent,
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: _submit,
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.add_rounded,
                        size: 20,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        createLabel,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            // Hero card: icon + editable title + calm description
            InsetGroupedCard(
              borderRadius: 20,
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SquircleIconBadge(
                        icon: AppIcons.getIconData(widget.template.iconName),
                        color: accent,
                        size: 46,
                        iconSize: 23,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _titleController,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 15.5,
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            labelText: l10n.projTplNameLabel,
                            hintText: l10n.projTplNameHint,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            filled: false,
                            contentPadding:
                                const EdgeInsets.symmetric(vertical: 4),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (widget.template.description.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      widget.template.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.65),
                        height: 1.45,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Include groups toggle
            InsetGroupedCard(
              borderRadius: 18,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.projTplIncludeGroups,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _includeGroupsAndTasks
                                ? l10n.projTplPickBelow
                                : l10n.projTplEmptyNotice,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.56),
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _includeGroupsAndTasks,
                      onChanged: (v) {
                        HapticFeedback.selectionClick();
                        setState(() => _includeGroupsAndTasks = v);
                      },
                    ),
                  ],
                ),
              ),
            ),

            AnimatedSize(
              duration: AppDesignTokens.normal,
              curve: AppDesignTokens.easeOut,
              alignment: Alignment.topCenter,
              child: _includeGroupsAndTasks
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            6,
                            18,
                            4,
                            8,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '${l10n.projTplGroupsBadge(widget.template.groups.length)} · ${l10n.projTplTasksBadge(selectedCount)}',
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme.onSurface
                                        .withValues(alpha: 0.58),
                                  ),
                                ),
                              ),
                              InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: _toggleAll,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  child: Text(
                                    allSelected
                                        ? l10n.projTplDeselectAll
                                        : l10n.projTplSelectAll,
                                    style:
                                        theme.textTheme.labelMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: accent,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        for (final entry in widget.template.groups.entries) ...[
                          InsetGroupedCard(
                            borderRadius: 18,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(14, 10, 14, 8),
                                  color: isDark
                                      ? Colors.white.withValues(alpha: 0.03)
                                      : accent.withValues(alpha: 0.045),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          entry.key,
                                          style: theme.textTheme.labelLarge
                                              ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 13,
                                            color: accent,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        '${_selectedTasksByGroup[entry.key]?.length ?? 0}/${entry.value.length}',
                                        style: theme.textTheme.labelSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.w700,
                                          color: colorScheme.onSurface
                                              .withValues(alpha: 0.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                for (var i = 0;
                                    i < entry.value.length;
                                    i++) ...[
                                  if (i > 0)
                                    Divider(
                                      height: AppDesignTokens.hairline,
                                      thickness: AppDesignTokens.hairline,
                                      indent: 48,
                                      color: AppDesignTokens.hairlineColor(
                                        context,
                                      ),
                                    ),
                                  _TaskCheckRow(
                                    title: entry.value[i],
                                    checked: _selectedTasksByGroup[entry.key]
                                            ?.contains(entry.value[i]) ??
                                        false,
                                    color: accent,
                                    onTap: () => _toggleTask(
                                      entry.key,
                                      entry.value[i],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TaskCheckRow extends StatelessWidget {
  const _TaskCheckRow({
    required this.title,
    required this.checked,
    required this.color,
    required this.onTap,
  });

  final String title;
  final bool checked;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          child: Row(
            children: [
              CircularCheckToggle(
                checked: checked,
                color: color,
                size: 21,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: checked ? FontWeight.w600 : FontWeight.w400,
                    color: checked
                        ? colorScheme.onSurface
                        : colorScheme.onSurface.withValues(alpha: 0.45),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
