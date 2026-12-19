import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/features/reflections/presentation/widgets/apple_morph_route.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'community_templates_sheet.dart';
import 'project_templates_catalog.dart';
import 'template_preview_page.dart';

export 'project_templates_catalog.dart';

class ProjectTemplatesSheet extends StatefulWidget {
  const ProjectTemplatesSheet({super.key, required this.onSelect});
  final ValueChanged<ProjectTemplateSelection> onSelect;

  /// Opens [ProjectTemplatesSheet] with an Apple spatial morph from [sourceContext].
  static Future<void> open(
    BuildContext context, {
    required ValueChanged<ProjectTemplateSelection> onSelect,
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 12,
  }) {
    final sourceRect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push<void>(
      AppleMorphRoute<void>(
        sourceRect: sourceRect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => ProjectTemplatesSheet(onSelect: onSelect),
      ),
    );
  }

  @override
  State<ProjectTemplatesSheet> createState() => _ProjectTemplatesSheetState();
}

class _ProjectTemplatesSheetState extends State<ProjectTemplatesSheet> {
  final TextEditingController _searchController = TextEditingController();
  ProjectTemplateCategory _selectedCategory = ProjectTemplateCategory.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ProjectStarterTemplate> _filteredTemplates(AppLocalizations l10n) {
    final query = _searchController.text.trim().toLowerCase();
    return ProjectStarterTemplate.localizedTemplates(l10n).where((t) {
      if (_selectedCategory != ProjectTemplateCategory.all &&
          t.category != _selectedCategory) {
        return false;
      }
      if (query.isEmpty) return true;
      final inTitle = t.title.toLowerCase().contains(query);
      final inDesc = t.description.toLowerCase().contains(query);
      final inGroups = t.groups.entries.any((e) =>
          e.key.toLowerCase().contains(query) ||
          e.value.any((task) => task.toLowerCase().contains(query)));
      return inTitle || inDesc || inGroups;
    }).toList();
  }

  void _openPreview(ProjectStarterTemplate template) {
    HapticFeedback.selectionClick();
    Navigator.of(context).push<void>(
      CupertinoPageRoute<void>(
        builder: (previewCtx) => TemplatePreviewPage(
          template: template,
          onCreate: (selection) {
            Navigator.of(previewCtx).pop();
            Navigator.of(context).pop();
            widget.onSelect(selection);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final templates = _filteredTemplates(l10n);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: theme.scaffoldBackgroundColor,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close_rounded),
            tooltip: l10n.actionCancel,
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            l10n.projTplSheetTitle,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.6),
            child: Container(
              height: 0.6,
              color: AppDesignTokens.hairlineColor(context),
            ),
          ),
        ),
        body: Column(
          children: [
            // Compact search bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.06)
                      : colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13.5),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.projTplSearchHint,
                    hintStyle: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.45),
                      fontSize: 13,
                    ),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      size: 19,
                      color: colorScheme.onSurface.withValues(alpha: 0.48),
                    ),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close_rounded, size: 17),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
            ),

            // Smooth fading category pills + explicit Community button
            SizedBox(
              height: 36,
              child: EdgeFadeHorizontalList(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final cat in ProjectTemplateCategory.values) ...[
                    SelectablePill(
                      label: ProjectStarterTemplate.localizedCategoryLabel(
                        l10n,
                        cat,
                      ),
                      selected: _selectedCategory == cat,
                      color: colorScheme.primary,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _selectedCategory = cat);
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                  SelectablePill(
                    label: l10n.projCommunityBtn,
                    icon: Icons.public_rounded,
                    selected: false,
                    color: const Color(0xFF007AFF),
                    onTap: () {
                      HapticFeedback.lightImpact();
                      CommunityTemplatesSheet.open(context);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Calm grouped template list
            Expanded(
              child: templates.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          l10n.projTplEmpty,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color:
                                colorScheme.onSurface.withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                    )
                  : ListView(
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      padding: const EdgeInsets.fromLTRB(16, 2, 16, 32),
                      children: [
                        InsetGroupedCard(
                          borderRadius: 20,
                          child: Column(
                            children: [
                              for (var i = 0; i < templates.length; i++) ...[
                                if (i > 0)
                                  Divider(
                                    height: AppDesignTokens.hairline,
                                    thickness: AppDesignTokens.hairline,
                                    indent: 66,
                                    color:
                                        AppDesignTokens.hairlineColor(context),
                                  ),
                                _CalmTemplateRow(
                                  template: templates[i],
                                  metaLabel:
                                      '${l10n.projTplGroupsBadge(templates[i].groups.length)} · ${l10n.projTplTasksBadge(templates[i].totalTasksCount)}',
                                  onTap: () => _openPreview(templates[i]),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CalmTemplateRow extends StatelessWidget {
  const _CalmTemplateRow({
    required this.template,
    required this.metaLabel,
    required this.onTap,
  });

  final ProjectStarterTemplate template;
  final String metaLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final accent =
        AppIcons.parseColor(template.colorHex) ?? colorScheme.primary;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          child: Row(
            children: [
              SquircleIconBadge(
                icon: AppIcons.getIconData(template.iconName),
                color: accent,
                size: 40,
                iconSize: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      template.title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      metaLabel,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.56),
                        fontSize: 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: colorScheme.onSurface.withValues(alpha: 0.32),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
