import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_icons.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/widgets/icon_color_picker.dart';
import 'package:al_ribat/features/reflections/presentation/widgets/apple_morph_route.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

class NewProjectDialog extends StatefulWidget {
  const NewProjectDialog({
    super.key,
    required this.onCreate,
    this.onOpenTemplates,
    this.onImportProject,
  });

  final Future<void> Function({
    required String projectName,
    String? description,
    String? iconName,
    String? colorHex,
  }) onCreate;
  final VoidCallback? onOpenTemplates;
  final VoidCallback? onImportProject;

  /// Opens [NewProjectDialog] with an Apple spatial morph from [sourceContext].
  static Future<void> open(
    BuildContext context, {
    required Future<void> Function({
      required String projectName,
      String? description,
      String? iconName,
      String? colorHex,
    }) onCreate,
    VoidCallback? onOpenTemplates,
    VoidCallback? onImportProject,
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 18,
  }) {
    final sourceRect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push<void>(
      AppleMorphRoute<void>(
        sourceRect: sourceRect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => NewProjectDialog(
          onCreate: onCreate,
          onOpenTemplates: onOpenTemplates,
          onImportProject: onImportProject,
        ),
      ),
    );
  }

  @override
  State<NewProjectDialog> createState() => _NewProjectDialogState();
}

class _NewProjectDialogState extends State<NewProjectDialog> {
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _selectedIcon = 'folder_special';
  String _selectedColor = '#1F6F4A';
  bool _loading = false;

  static const _availableIcons = [
    'folder_special',
    'mosque',
    'menu_book',
    'book',
    'code',
    'rocket_launch',
    'lightbulb',
    'star',
    'flag',
    'fitness_center',
  ];

  static const _availableColors = [
    '#1F6F4A',
    '#007AFF',
    '#7C3AED',
    '#FF9500',
    '#F43F5E',
    '#34C759',
    '#00897B',
    '#5C6BC0',
  ];

  @override
  void initState() {
    super.initState();
    _nameCtrl.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty || _loading) return;
    HapticFeedback.mediumImpact();
    setState(() => _loading = true);
    try {
      await widget.onCreate(
        projectName: name,
        description:
            _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
        iconName: _selectedIcon,
        colorHex: _selectedColor,
      );
      if (mounted) Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final cardColor = theme.cardTheme.color ??
        (isDark ? const Color(0xFF111B2E) : Colors.white);
    final dividerColor = colorScheme.onSurface.withValues(alpha: 0.08);
    final activeColor =
        AppIcons.parseColor(_selectedColor) ?? colorScheme.primary;
    final canSubmit = _nameCtrl.text.trim().isNotEmpty;

    final l10n = AppLocalizations.of(context);
    final hasQuickActions =
        widget.onOpenTemplates != null || widget.onImportProject != null;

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
            l10n.projectsNewButton,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(0.6),
            child: Container(height: 0.6, color: dividerColor),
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
            child: AnimatedContainer(
              duration: AppDesignTokens.fast,
              curve: AppDesignTokens.easeOut,
              height: 50,
              decoration: BoxDecoration(
                color: canSubmit
                    ? activeColor
                    : colorScheme.onSurface.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                boxShadow: canSubmit && !isDark
                    ? [
                        BoxShadow(
                          color: activeColor.withValues(alpha: 0.26),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: canSubmit && !_loading ? _submit : null,
                  child: Center(
                    child: _loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.2,
                              color: Colors.white,
                            ),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.add_rounded,
                                size: 20,
                                color: canSubmit
                                    ? Colors.white
                                    : colorScheme.onSurface
                                        .withValues(alpha: 0.38),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                l10n.projectCreateAction,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: canSubmit
                                      ? Colors.white
                                      : colorScheme.onSurface
                                          .withValues(alpha: 0.38),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            if (hasQuickActions) ...[
              Row(
                children: [
                  if (widget.onOpenTemplates != null)
                    Expanded(
                      child: _QuickOptionTile(
                        icon: Icons.auto_awesome_rounded,
                        label: l10n.projectsTemplatesButton,
                        color: colorScheme.primary,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          Navigator.pop(context);
                          widget.onOpenTemplates!();
                        },
                      ),
                    ),
                  if (widget.onOpenTemplates != null &&
                      widget.onImportProject != null)
                    const SizedBox(width: 10),
                  if (widget.onImportProject != null)
                    Expanded(
                      child: _QuickOptionTile(
                        icon: Icons.qr_code_scanner_rounded,
                        label: l10n.projectsImportSharedTitle,
                        color: const Color(0xFF007AFF),
                        onTap: () {
                          HapticFeedback.lightImpact();
                          Navigator.pop(context);
                          widget.onImportProject!();
                        },
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
            ],
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: dividerColor, width: 0.7),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                    child: Row(
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: activeColor.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            AppIcons.getIconData(_selectedIcon),
                            color: activeColor,
                            size: 23,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _nameCtrl,
                            autofocus: true,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 15.5,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              hintText: l10n.projectNameHint,
                              hintStyle: theme.textTheme.bodyMedium?.copyWith(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.38),
                              ),
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 2,
                                vertical: 6,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 0.6, thickness: 0.6, color: dividerColor),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
                    child: TextField(
                      controller: _descCtrl,
                      maxLines: 2,
                      minLines: 1,
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: l10n.projectDescHint,
                        hintStyle: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.45),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 4,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(6, 18, 6, 8),
              child: Text(
                l10n.projectIconColorLabel,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface.withValues(alpha: 0.56),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: dividerColor, width: 0.7),
              ),
              padding: const EdgeInsets.all(14),
              child: IconColorPickerWidget(
                selectedIcon: _selectedIcon,
                selectedColor: _selectedColor,
                colors: _availableColors,
                quickIcons: _availableIcons,
                fallbackColor: activeColor,
                onIconSelected: (icon) => setState(() => _selectedIcon = icon),
                onColorSelected: (hex) => setState(() => _selectedColor = hex),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickOptionTile extends StatelessWidget {
  const _QuickOptionTile({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InsetGroupedCard(
      borderRadius: 16,
      elevationShadow: false,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SquircleIconBadge(
                  icon: icon,
                  color: color,
                  size: 30,
                  iconSize: 16,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
