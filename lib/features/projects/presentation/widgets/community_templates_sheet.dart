import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../application/project_metadata_facade.dart';
import 'import_project_sheet.dart';
import 'project_templates_sheet.dart';

class CommunityTemplatesSheet extends StatefulWidget {
  const CommunityTemplatesSheet({super.key});

  static Future<void> open(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const CommunityTemplatesSheet(),
    );
  }

  @override
  State<CommunityTemplatesSheet> createState() =>
      _CommunityTemplatesSheetState();
}

class _CommunityTemplatesSheetState extends State<CommunityTemplatesSheet> {
  final _searchCtrl = TextEditingController();
  ProjectTemplateCategory _selectedCategory = ProjectTemplateCategory.all;
  final List<CloudSharedProject> _items = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  bool _hasMore = false;
  bool _loading = false;
  bool _loadingMore = false;
  String? _errorMsg;

  @override
  void initState() {
    super.initState();
    if (CloudProjectShareService.isAvailable) {
      _load(reset: true);
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String? get _categoryParam => switch (_selectedCategory) {
        ProjectTemplateCategory.all => null,
        ProjectTemplateCategory.faithAndKnowledge => 'faithAndKnowledge',
        ProjectTemplateCategory.techAndWork => 'techAndWork',
        ProjectTemplateCategory.lifeAndWellness => 'lifeAndWellness',
      };

  Future<void> _load({required bool reset}) async {
    if (!CloudProjectShareService.isAvailable) return;
    setState(() {
      if (reset) {
        _loading = true;
        _errorMsg = null;
      } else {
        _loadingMore = true;
      }
    });

    try {
      final page = await CloudProjectShareService.fetchCommunityTemplates(
        category: _categoryParam,
        startAfter: reset ? null : _lastDoc,
      );
      if (!mounted) return;
      setState(() {
        if (reset) _items.clear();
        _items.addAll(page.items);
        _lastDoc = page.lastDocument;
        _hasMore = page.hasMore;
      });
    } on CloudShareException catch (e) {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      setState(() {
        _errorMsg = switch (e.code) {
          CloudShareErrorCode.unavailable => l10n.projCloudUnavailable,
          CloudShareErrorCode.permissionDenied => l10n.projCloudErrPermission,
          _ => l10n.projCloudErrNetwork,
        };
      });
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _errorMsg = AppLocalizations.of(context).projCloudErrNetwork,
      );
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
          _loadingMore = false;
        });
      }
    }
  }

  List<CloudSharedProject> get _filteredItems {
    final q = _searchCtrl.text.trim().toLowerCase();
    if (q.isEmpty) return _items;
    return _items.where((item) {
      final p = item.package;
      return p.projectName.toLowerCase().contains(q) ||
          (p.projectDescription?.toLowerCase().contains(q) ?? false) ||
          (p.authorName?.toLowerCase().contains(q) ?? false) ||
          item.shortCode.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _report(BuildContext btnCtx, CloudSharedProject item) async {
    final l10n = AppLocalizations.of(context);
    final reason = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Container(
        decoration: BoxDecoration(
          color: Theme.of(sheetCtx).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppDesignTokens.radiusSheet),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSheetHeader(
                  icon: Icons.flag_outlined,
                  title: l10n.projCommunityReportTooltip,
                  color: const Color(0xFFFF3B30),
                ),
                const SizedBox(height: 8),
                SoftActionButton(
                  label: l10n.projCommunityReportReasonSpam,
                  color: const Color(0xFFFF9500),
                  onTap: () => Navigator.pop(sheetCtx, 'spam'),
                ),
                const SizedBox(height: 8),
                SoftActionButton(
                  label: l10n.projCommunityReportReasonInappropriate,
                  color: const Color(0xFFFF3B30),
                  onTap: () => Navigator.pop(sheetCtx, 'inappropriate'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (reason == null || !mounted) return;
    try {
      await CloudProjectShareService.reportTemplate(
        item.shortCode,
        reason: reason,
      );
      if (mounted) appSnack(context, l10n.projCommunityReportSent);
    } on CloudShareException catch (e) {
      if (!mounted) return;
      appSnack(
        context,
        e.code == CloudShareErrorCode.signInRequired
            ? l10n.projCloudSignInRequired
            : l10n.projCloudErrNetwork,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final primary = colorScheme.primary;
    final available = CloudProjectShareService.isAvailable;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.90,
      ),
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
          AppSheetHeader(
            icon: Icons.public_rounded,
            title: l10n.projCommunityTitle,
            subtitle: l10n.projCommunitySubtitle,
            color: primary,
          ),
          if (!available)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
              child: InsetGroupedCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    SquircleIconBadge(
                      icon: Icons.cloud_off_rounded,
                      color: primary,
                      size: 48,
                      iconSize: 24,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l10n.projCommunityOfflineTitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.projCommunityOfflineDesc,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.68),
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SoftActionButton(
                      label: l10n.projCommunityImportOfflineBtn,
                      icon: Icons.download_rounded,
                      color: primary,
                      filled: true,
                      onTap: () {
                        Navigator.pop(context);
                        ImportProjectSheet.open(context);
                      },
                    ),
                  ],
                ),
              ),
            )
          else ...[
            // Search input (borderless soft style)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: l10n.projCommunitySearchHint,
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    filled: false,
                    fillColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 11),
                  ),
                ),
              ),
            ),

            // Category filter pills
            SizedBox(
              height: 40,
              child: EdgeFadeHorizontalList(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  for (final cat in ProjectTemplateCategory.values)
                    SelectablePill(
                      label: ProjectStarterTemplate.localizedCategoryLabel(
                        l10n,
                        cat,
                      ),
                      selected: _selectedCategory == cat,
                      compact: true,
                      icon: cat.icon,
                      color: primary,
                      onTap: () {
                        if (_selectedCategory == cat) return;
                        HapticFeedback.selectionClick();
                        setState(() => _selectedCategory = cat);
                        _load(reset: true);
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Flexible(
              child: _loading
                  ? const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : _errorMsg != null
                      ? Padding(
                          padding: const EdgeInsets.all(20),
                          child: InsetGroupedCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _errorMsg!,
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall,
                                ),
                                const SizedBox(height: 10),
                                SoftActionButton(
                                  label: l10n.actionRetry,
                                  color: primary,
                                  onTap: () => _load(reset: true),
                                ),
                              ],
                            ),
                          ),
                        )
                      : _filteredItems.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.all(32),
                              child: Text(
                                l10n.projCommunityEmpty,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colorScheme.onSurface
                                      .withValues(alpha: 0.62),
                                ),
                              ),
                            )
                          : ListView.separated(
                              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                              physics: const BouncingScrollPhysics(),
                              itemCount:
                                  _filteredItems.length + (_hasMore ? 1 : 0),
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (ctx, idx) {
                                if (idx >= _filteredItems.length) {
                                  return SoftActionButton(
                                    label: l10n.projCommunityLoadMore,
                                    color: primary,
                                    onTap: () {
                                      if (_loadingMore) return;
                                      _load(reset: false);
                                    },
                                  );
                                }
                                final item = _filteredItems[idx];
                                return StaggeredEntrance(
                                  index: idx,
                                  child: _CommunityTemplateCard(
                                    item: item,
                                    onInstall: () {
                                      Navigator.pop(context);
                                      ImportProjectSheet.open(
                                        context,
                                        initialPackage: item.package,
                                      );
                                      CloudProjectShareService
                                          .incrementInstallCount(
                                        item.shortCode,
                                      );
                                    },
                                    onReport: () => _report(ctx, item),
                                  ),
                                );
                              },
                            ),
            ),
          ],
          const SafeArea(top: false, child: SizedBox(height: 6)),
        ],
      ),
    );
  }
}

class _CommunityTemplateCard extends StatelessWidget {
  const _CommunityTemplateCard({
    required this.item,
    required this.onInstall,
    required this.onReport,
  });

  final CloudSharedProject item;
  final VoidCallback onInstall;
  final VoidCallback onReport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final pkg = item.package;
    final accent = AppIcons.parseColor(pkg.colorHex) ?? colorScheme.primary;
    final icon = AppIcons.getIconData(pkg.iconName);

    return InsetGroupedCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SquircleIconBadge(
                icon: icon,
                color: accent,
                size: 42,
                iconSize: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pkg.projectName,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      [
                        if (pkg.authorName != null &&
                            pkg.authorName!.isNotEmpty)
                          pkg.authorName!,
                        l10n.projShareMsgStats(
                          pkg.tasks.length,
                          pkg.groups.length,
                        ),
                      ].join(' • '),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.62),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onReport,
                tooltip: l10n.projCommunityReportTooltip,
                icon: Icon(
                  Icons.flag_outlined,
                  size: 18,
                  color: colorScheme.onSurface.withValues(alpha: 0.45),
                ),
                visualDensity: VisualDensity.compact,
              ),
            ],
          ),
          if (pkg.projectDescription != null &&
              pkg.projectDescription!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              pkg.projectDescription!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.78),
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        l10n.projCloudInstallCount(item.installCount),
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                    Text(
                      item.shortCode,
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.5,
                        color: colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SelectablePill(
                label: l10n.projCommunityInstallBtn,
                selected: true,
                compact: true,
                icon: Icons.download_rounded,
                color: accent,
                onTap: onInstall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
