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
import 'package:al_ribat/l10n/app_localizations.dart';

class AppearanceTypographySheet extends ConsumerStatefulWidget {
  const AppearanceTypographySheet({super.key});

  static Future<void> open(BuildContext context) {
    final theme = Theme.of(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDesignTokens.radiusSheet),
        ),
      ),
      builder: (_) => const AppearanceTypographySheet(),
    );
  }

  @override
  ConsumerState<AppearanceTypographySheet> createState() =>
      _AppearanceTypographySheetState();
}

class _AppearanceTypographySheetState
    extends ConsumerState<AppearanceTypographySheet> {
  bool _importingFont = false;

  Future<void> _update(AppSettings next) async {
    await ref.read(settingsProvider.notifier).updateSettings(next);
  }

  Future<void> _pickCustomFont(AppSettings current) async {
    if (_importingFont) return;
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
      appSnack(context, 'تم تفعيل الخط «${imported.displayName}».');
    } on FormatException catch (e) {
      if (!mounted) return;
      appSnack(context, e.message);
    } catch (_) {
      if (!mounted) return;
      appSnack(context, 'تعذر تحميل ملف الخط. تأكد أنه بصيغة TTF أو OTF.');
    } finally {
      if (mounted) setState(() => _importingFont = false);
    }
  }

  Future<void> _removeCustomFont(AppSettings current) async {
    final prevPath = current.customFontPath;
    final prevName = current.customFontName;
    final wasActive = current.fontFamily == AppFontFamily.custom;
    await _update(
      current.copyWith(
        fontFamily: wasActive ? AppFontFamily.tajawal : current.fontFamily,
        clearCustomFont: true,
      ),
    );
    if (!mounted) return;
    appSnack(
      context,
      'تمت إزالة الخط المخصص.',
      actionLabel: 'تراجع',
      onAction: () {
        if (prevPath == null) return;
        CustomFontLoader.ensureLoaded(prevPath).then((_) {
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

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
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

    const builtInFonts = [
      (
        family: AppFontFamily.tajawal,
        label: 'تجوّل — Tajawal',
        hint: 'الافتراضي • سلس وهادئ للقراءة اليومية',
      ),
      (
        family: AppFontFamily.cairo,
        label: 'كايرو — Cairo',
        hint: 'عصري وواضح بزوايا متوازنة',
      ),
      (
        family: AppFontFamily.ibmPlexSansArabic,
        label: 'IBM Plex Arabic',
        hint: 'هندسي احترافي مريح للأرقام والنصوص',
      ),
      (
        family: AppFontFamily.thmanyah,
        label: 'ثمانية — Thmanyah',
        hint: 'يُحمّل محلياً من حزمة الخطوط إن توفّر',
      ),
    ];

    return Directionality(
      textDirection: Directionality.of(context),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.88,
        minChildSize: 0.55,
        maxChildSize: 0.94,
        builder: (context, scrollCtrl) => Column(
          children: [
            AppSheetHeader(
              icon: Icons.translate_rounded,
              title: l10n.settingsTypographyTitle,
              subtitle: l10n.appTagline,
            ),
            Expanded(
              child: ListView(
                controller: scrollCtrl,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                children: [
                  // Live Preview Card
                  InsetGroupedCard(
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
                              'معاينة مباشرة',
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
                                settings.fontFamily == AppFontFamily.custom
                                    ? (settings.customFontName ?? 'خط مخصص')
                                    : settings.fontFamily.arabicLabel,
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
                          child: Text(l10n.settingsPreviewSample(sampleTime)),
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

                  const SizedBox(height: 18),
                  _SectionLabel(label: l10n.settingsLanguageLabel),
                  const SizedBox(height: 8),
                  EdgeFadeHorizontalList(
                    height: 38,
                    padding: EdgeInsets.zero,
                    children: [
                      for (final lang in AppLanguage.values)
                        SelectablePill(
                          label: lang == AppLanguage.system
                              ? l10n.settingsLanguageSystem
                              : lang.nativeLabel,
                          selected: settings.language == lang,
                          color: colorScheme.primary,
                          onTap: () =>
                              _update(settings.copyWith(language: lang)),
                        ),
                    ],
                  ),

                  const SizedBox(height: 18),
                  _SectionLabel(label: l10n.settingsFontLabel),
                  const SizedBox(height: 8),
                  InsetGroupedCard(
                    child: Column(
                      children: [
                        for (var i = 0; i < builtInFonts.length; i++) ...[
                          _FontOptionRow(
                            title: builtInFonts[i].label,
                            subtitle: builtInFonts[i].hint,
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
                        // Custom Font Row
                        _FontOptionRow(
                          title: hasCustom
                              ? (settings.customFontName ?? 'خط مخصص')
                              : 'اختيار خط من جهازك (TTF / OTF)',
                          subtitle: hasCustom
                              ? 'خط مخصص محفوظ محلياً داخل التطبيق'
                              : 'أضف أي خط تملكه لتطبيقه على كامل الواجهة',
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
                                  tooltip: 'إزالة الخط المخصص',
                                  onPressed: () => _removeCustomFont(settings),
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    size: 19,
                                    color: Colors.redAccent
                                        .withValues(alpha: 0.85),
                                  ),
                                ),
                              IconButton(
                                tooltip:
                                    hasCustom ? 'تغيير ملف الخط' : 'رفع ملف خط',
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

                  const SizedBox(height: 18),
                  const _SectionLabel(label: 'حجم النص'),
                  const SizedBox(height: 8),
                  EdgeFadeHorizontalList(
                    height: 38,
                    padding: EdgeInsets.zero,
                    children: [
                      for (final scale in AppTextScale.values)
                        SelectablePill(
                          label: scale.arabicLabel,
                          selected: settings.textScale == scale,
                          color: colorScheme.primary,
                          onTap: () =>
                              _update(settings.copyWith(textScale: scale)),
                        ),
                    ],
                  ),

                  const SizedBox(height: 18),
                  const _SectionLabel(label: 'الأرقام والتاريخ'),
                  const SizedBox(height: 8),
                  InsetGroupedCard(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'نظام الأرقام',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'ينطبق على الساعات والتواريخ والأرقام',
                                      style: TextStyle(fontSize: 11.5),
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
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'إظهار التاريخ الهجري',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'يظهر بهدوء أسفل التاريخ الميلادي في الرئيسية',
                                      style: TextStyle(fontSize: 11.5),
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color:
              Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.58),
        ),
      ),
    );
  }
}

class _FontOptionRow extends StatelessWidget {
  const _FontOptionRow({
    required this.title,
    required this.subtitle,
    required this.titleStyle,
    required this.selected,
    required this.accent,
    required this.onTap,
    this.trailing,
  });

  final String title;
  final String subtitle;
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          child: Row(
            children: [
              CircularCheckToggle(checked: selected, color: accent, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: titleStyle),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11.5,
                        color: colorScheme.onSurface.withValues(alpha: 0.55),
                      ),
                    ),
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
