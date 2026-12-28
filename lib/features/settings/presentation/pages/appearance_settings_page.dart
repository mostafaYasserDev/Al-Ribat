import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/security/app_security.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/core/theme/custom_font_loader.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/core/utils/hijri_date.dart';
import 'package:al_ribat/core/utils/numeral_formatter.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';
import 'package:al_ribat/l10n/app_localizations.dart';

/// Full dedicated page for configuring fonts (built-in & custom TTF/OTF),
/// text scale, numeral system (123 / ١٢٣), and Hijri date visibility.
class AppearanceSettingsPage extends ConsumerStatefulWidget {
  const AppearanceSettingsPage({super.key});

  @override
  ConsumerState<AppearanceSettingsPage> createState() =>
      _AppearanceSettingsPageState();
}

class _AppearanceSettingsPageState
    extends ConsumerState<AppearanceSettingsPage> {
  bool _importingFont = false;

  Future<void> _update(AppSettings next) async {
    await ref.read(settingsProvider.notifier).updateSettings(next);
  }

  Future<void> _pickCustomFont(AppSettings current) async {
    if (_importingFont) return;
    final l10n = AppLocalizations.of(context);
    setState(() => _importingFont = true);
    try {
      final result = await AppSecurity.runExternalFlow(
        () => FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: const ['ttf', 'otf'],
          withData: false,
        ),
      );
      final path = result?.files.single.path;
      if (path == null || path.trim().isEmpty) return;

      final imported = await CustomFontLoader.importAndLoad(path);
      await _update(
        current.copyWith(
          fontFamily: AppFontFamily.custom,
          customFontPath: imported.path,
          customFontName: imported.displayName,
        ),
      );
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      appSnack(context, imported.displayName);
    } on FormatException catch (e) {
      if (!mounted) return;
      appSnack(context, e.message);
    } catch (_) {
      if (!mounted) return;
      appSnack(context, l10n.settingsFontError);
    } finally {
      if (mounted) setState(() => _importingFont = false);
    }
  }

  Future<void> _removeCustomFont(AppSettings current) async {
    final l10n = AppLocalizations.of(context);
    final prevPath = current.customFontPath;
    final prevName = current.customFontName;
    final wasActive = current.fontFamily == AppFontFamily.custom;
    await _update(
      current.copyWith(
        fontFamily: wasActive ? AppFontFamily.thmanyah : current.fontFamily,
        clearCustomFont: true,
      ),
    );
    if (!mounted) return;
    appSnack(
      context,
      l10n.settingsFontRemoved,
      actionLabel: l10n.actionUndo,
      onAction: () {
        if (prevPath == null) return;
        CustomFontLoader.ensureLoaded(prevPath).then((ok) {
          if (!mounted || !ok) return;
          _update(
            current.copyWith(
              fontFamily: wasActive ? AppFontFamily.custom : current.fontFamily,
              customFontPath: prevPath,
              customFontName: prevName,
            ),
          );
        });
      },
    );
  }

  String _scaleLabel(AppLocalizations l10n, AppTextScale scale) =>
      switch (scale) {
        AppTextScale.compact => l10n.scaleCompact,
        AppTextScale.normal => l10n.scaleNormal,
        AppTextScale.comfortable => l10n.scaleComfortable,
        AppTextScale.large => l10n.scaleLarge,
      };

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final hasCustom = (settings.customFontPath ?? '').isNotEmpty;
    final todayHijri = HijriDate.fromGregorian(DateTime.now())
        .formatArabic(numerals: settings.numeralSystem);
    final sampleTime = NumeralFormatter.format('05:12', settings.numeralSystem);

    final previewStyle = AppTypography.previewStyleFor(
      settings.fontFamily,
      fontSize: 16.5 * settings.textScale.factor,
      fontWeight: FontWeight.w800,
      color: colorScheme.onSurface,
    );

    final builtInFonts = [
      (family: AppFontFamily.thmanyah, label: l10n.fontThmanyah),
      (family: AppFontFamily.tajawal, label: l10n.fontTajawal),
      (family: AppFontFamily.cairo, label: l10n.fontCairo),
      (family: AppFontFamily.ibmPlexSansArabic, label: l10n.fontIbmPlex),
      (family: AppFontFamily.rubik, label: l10n.fontRubik),
    ];

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          FrostedSettingsSliverAppBar(title: l10n.settingsAppearanceTitle),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Live Preview Card
                StaggeredEntrance(
                  index: 0,
                  child: InsetGroupedCard(
                    padding: const EdgeInsets.all(16),
                    gradient: LinearGradient(
                      begin: AlignmentDirectional.topStart,
                      end: AlignmentDirectional.bottomEnd,
                      colors: [
                        colorScheme.primary
                            .withValues(alpha: isDark ? 0.16 : 0.08),
                        AppDesignTokens.cardColor(context),
                      ],
                    ),
                    borderColor: colorScheme.primary
                        .withValues(alpha: isDark ? 0.24 : 0.16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              l10n.settingsLivePreview,
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: colorScheme.primary,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2.5,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    colorScheme.primary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                switch (settings.fontFamily) {
                                  AppFontFamily.thmanyah => l10n.fontThmanyah,
                                  AppFontFamily.tajawal => l10n.fontTajawal,
                                  AppFontFamily.cairo => l10n.fontCairo,
                                  AppFontFamily.ibmPlexSansArabic =>
                                    l10n.fontIbmPlex,
                                  AppFontFamily.rubik => l10n.fontRubik,
                                  AppFontFamily.custom =>
                                    settings.customFontName ?? l10n.fontCustom,
                                },
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        AnimatedDefaultTextStyle(
                          duration: AppDesignTokens.fast,
                          style: previewStyle,
                          child: Text(
                            AppTypography.kashidaDisplay(
                              l10n.settingsPreviewSample(sampleTime),
                              fontFamily: settings.fontFamily,
                              locale: Localizations.localeOf(context),
                            ),
                            semanticsLabel:
                                l10n.settingsPreviewSample(sampleTime),
                          ),
                        ),
                        if (settings.showHijriDate) ...[
                          const SizedBox(height: 5),
                          Text(
                            todayHijri,
                            style: AppTypography.previewStyleFor(
                              settings.fontFamily,
                              fontSize: 12.5 * settings.textScale.factor,
                              fontWeight: FontWeight.w600,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.62),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                // Font Selector
                const SizedBox(height: 20),
                _SectionHeader(label: l10n.settingsFontLabel),
                const SizedBox(height: 8),
                StaggeredEntrance(
                  index: 1,
                  child: InsetGroupedCard(
                    child: Column(
                      children: [
                        for (var i = 0; i < builtInFonts.length; i++) ...[
                          _FontRow(
                            title: builtInFonts[i].label,
                            titleStyle: AppTypography.previewStyleFor(
                              builtInFonts[i].family,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: colorScheme.onSurface,
                            ),
                            selected:
                                settings.fontFamily == builtInFonts[i].family,
                            accent: colorScheme.primary,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              _update(
                                settings.copyWith(
                                  fontFamily: builtInFonts[i].family,
                                ),
                              );
                            },
                          ),
                          Divider(
                            height: 0.6,
                            thickness: 0.6,
                            indent: 48,
                            color: AppDesignTokens.hairlineColor(context),
                          ),
                        ],
                        _FontRow(
                          title: hasCustom
                              ? (settings.customFontName ?? l10n.fontCustom)
                              : l10n.settingsFontPickFromDevice,
                          subtitle: hasCustom
                              ? l10n.settingsFontCustomSaved
                              : l10n.settingsFontPickHint,
                          titleStyle: hasCustom
                              ? AppTypography.previewStyleFor(
                                  AppFontFamily.custom,
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.onSurface,
                                )
                              : TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.primary,
                                ),
                          selected:
                              settings.fontFamily == AppFontFamily.custom &&
                                  hasCustom,
                          accent: colorScheme.primary,
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (hasCustom)
                                IconButton(
                                  tooltip: l10n.actionDelete,
                                  onPressed: () => _removeCustomFont(settings),
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    size: 19,
                                    color: Colors.redAccent
                                        .withValues(alpha: 0.85),
                                  ),
                                ),
                              IconButton(
                                onPressed: _importingFont
                                    ? null
                                    : () => _pickCustomFont(settings),
                                icon: _importingFont
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Icon(
                                        Icons.upload_file_rounded,
                                        size: 20,
                                        color: colorScheme.primary,
                                      ),
                              ),
                            ],
                          ),
                          onTap: () {
                            if (hasCustom) {
                              HapticFeedback.selectionClick();
                              CustomFontLoader.ensureLoaded(
                                      settings.customFontPath)
                                  .then((_) {
                                _update(
                                  settings.copyWith(
                                    fontFamily: AppFontFamily.custom,
                                  ),
                                );
                              });
                            } else {
                              _pickCustomFont(settings);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // Text Size
                const SizedBox(height: 20),
                _SectionHeader(label: l10n.settingsTextSizeLabel),
                const SizedBox(height: 8),
                StaggeredEntrance(
                  index: 2,
                  child: InsetGroupedCard(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        for (final scale in AppTextScale.values)
                          Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 3),
                              child: GestureDetector(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  _update(settings.copyWith(textScale: scale));
                                },
                                child: AnimatedContainer(
                                  duration: AppDesignTokens.fast,
                                  curve: AppDesignTokens.easeOut,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    color: settings.textScale == scale
                                        ? colorScheme.primary
                                            .withValues(alpha: 0.14)
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(11),
                                    border: Border.all(
                                      color: settings.textScale == scale
                                          ? colorScheme.primary
                                              .withValues(alpha: 0.45)
                                          : Colors.transparent,
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    _scaleLabel(l10n, scale),
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: settings.textScale == scale
                                          ? FontWeight.w800
                                          : FontWeight.w600,
                                      color: settings.textScale == scale
                                          ? colorScheme.primary
                                          : colorScheme.onSurface
                                              .withValues(alpha: 0.72),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // Numerals & Hijri Date
                const SizedBox(height: 20),
                _SectionHeader(label: l10n.settingsNumeralsLabel),
                const SizedBox(height: 8),
                StaggeredEntrance(
                  index: 3,
                  child: InsetGroupedCard(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.settingsNumeralsLabel,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      l10n.settingsNumeralsHint,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: colorScheme.onSurface
                                            .withValues(alpha: 0.56),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SelectablePill(
                                    label: '123',
                                    compact: true,
                                    selected: settings.numeralSystem ==
                                        AppNumeralSystem.western,
                                    color: colorScheme.primary,
                                    onTap: () => _update(
                                      settings.copyWith(
                                        numeralSystem: AppNumeralSystem.western,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  SelectablePill(
                                    label: '١٢٣',
                                    compact: true,
                                    selected: settings.numeralSystem ==
                                        AppNumeralSystem.arabicIndic,
                                    color: colorScheme.primary,
                                    onTap: () => _update(
                                      settings.copyWith(
                                        numeralSystem:
                                            AppNumeralSystem.arabicIndic,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Divider(
                          height: 0.6,
                          thickness: 0.6,
                          indent: 14,
                          color: AppDesignTokens.hairlineColor(context),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 9,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      l10n.settingsShowHijri,
                                      style: const TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      l10n.settingsShowHijriHint,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: colorScheme.onSurface
                                            .withValues(alpha: 0.56),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Switch.adaptive(
                                value: settings.showHijriDate,
                                activeTrackColor: colorScheme.primary,
                                onChanged: (v) {
                                  HapticFeedback.selectionClick();
                                  _update(settings.copyWith(showHijriDate: v));
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
          color:
              Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.58),
        ),
      ),
    );
  }
}

class _FontRow extends StatelessWidget {
  const _FontRow({
    required this.title,
    required this.titleStyle,
    required this.selected,
    required this.accent,
    required this.onTap,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final TextStyle titleStyle;
  final bool selected;
  final Color accent;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colorScheme = Theme.of(context).colorScheme;
    return Material(
      color: selected
          ? accent.withValues(alpha: isDark ? 0.10 : 0.055)
          : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              CircularCheckToggle(checked: selected, color: accent, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: titleStyle),
                    if (subtitle != null) ...[
                      const SizedBox(height: 1),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: colorScheme.onSurface.withValues(alpha: 0.55),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      ),
    );
  }
}
