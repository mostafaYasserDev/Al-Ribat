import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;

import 'package:al_ribat/core/theme/app_moods.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../domain/reflection_entry.dart';

enum ReflectionShareStyle { cream, emerald, midnight, mood, minimal }

enum ReflectionShareRatio { auto, square, story }

class ReflectionShareCard extends StatelessWidget {
  const ReflectionShareCard({
    super.key,
    required this.entry,
    required this.style,
    required this.ratio,
    required this.fontFamily,
    required this.showTitle,
    required this.showDate,
    required this.showPrayer,
    required this.showMood,
    required this.showProject,
    required this.showBrand,
  });

  final ReflectionEntry entry;
  final ReflectionShareStyle style;
  final ReflectionShareRatio ratio;
  final AppFontFamily fontFamily;
  final bool showTitle;
  final bool showDate;
  final bool showPrayer;
  final bool showMood;
  final bool showProject;
  final bool showBrand;

  ({
    List<Color> bgColors,
    Color textColor,
    Color mutedColor,
    Color accentColor,
    Color borderColor,
    Color chipBg,
  }) _palette() {
    final moodColor =
        entry.moods.isNotEmpty ? AppMoods.find(entry.moods.first)?.color : null;
    final resolvedMood = moodColor ?? const Color(0xFF1F7A52);

    return switch (style) {
      ReflectionShareStyle.cream => (
          bgColors: const [Color(0xFFFCF8F0), Color(0xFFF3ECE0)],
          textColor: const Color(0xFF231F1A),
          mutedColor: const Color(0xFF6B6257),
          accentColor: const Color(0xFF1F6F4A),
          borderColor: const Color(0xFFDCCFB9),
          chipBg: const Color(0x141F6F4A),
        ),
      ReflectionShareStyle.emerald => (
          bgColors: const [Color(0xFF0E3E2E), Color(0xFF165B43)],
          textColor: const Color(0xFFF8FBF9),
          mutedColor: const Color(0xFFD4E8DD),
          accentColor: const Color(0xFFE7C77A),
          borderColor: const Color(0x33E7C77A),
          chipBg: const Color(0x22FFFFFF),
        ),
      ReflectionShareStyle.midnight => (
          bgColors: const [Color(0xFF0D1426), Color(0xFF1A2540)],
          textColor: const Color(0xFFF1F5F9),
          mutedColor: const Color(0xFFA7B4CC),
          accentColor: const Color(0xFF8CA8FF),
          borderColor: const Color(0x2E8CA8FF),
          chipBg: const Color(0x1FFFFFFF),
        ),
      ReflectionShareStyle.mood => (
          bgColors: [
            Color.lerp(resolvedMood, Colors.white, 0.88)!,
            Color.lerp(resolvedMood, Colors.white, 0.78)!,
          ],
          textColor: Color.lerp(resolvedMood, Colors.black, 0.68)!,
          mutedColor: Color.lerp(resolvedMood, Colors.black, 0.42)!,
          accentColor: resolvedMood,
          borderColor: resolvedMood.withValues(alpha: 0.28),
          chipBg: resolvedMood.withValues(alpha: 0.14),
        ),
      ReflectionShareStyle.minimal => (
          bgColors: const [Color(0xFFFFFFFF), Color(0xFFF8FAFC)],
          textColor: const Color(0xFF111827),
          mutedColor: const Color(0xFF6B7280),
          accentColor: const Color(0xFF1F7A52),
          borderColor: const Color(0xFFE5E7EB),
          chipBg: const Color(0x121F7A52),
        ),
    };
  }

  /// Formats the reflection as clean message text obeying the active privacy flags.
  String buildFormattedText(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final localeCode = locale.languageCode;
    final parts = <String>[];

    final title = entry.title?.trim() ?? '';
    if (showTitle && title.isNotEmpty) {
      parts.add('✨ $title');
    }

    final body = entry.text.trim();
    if (body.isNotEmpty) {
      parts.add(body);
    }

    if (showMood && entry.moods.isNotEmpty) {
      final moodsStr = entry.moods
          .map((m) => AppMoods.localizedLabel(context, m))
          .join(' · ');
      parts.add(moodsStr);
    }

    final meta = <String>[];
    if (showPrayer && (entry.prayerPhaseName?.isNotEmpty ?? false)) {
      meta.add(entry.prayerPhaseName!);
    }
    if (showProject && (entry.linkedContextTitle?.isNotEmpty ?? false)) {
      meta.add(entry.linkedContextTitle!);
    }
    if (showDate) {
      meta.add(DateFormat('d MMM yyyy', localeCode).format(entry.createdAt));
    }
    if (meta.isNotEmpty) {
      parts.add('— ${meta.join(' · ')}');
    }

    if (showBrand) {
      final brandName = AppTypography.kashidaDisplay(
        l10n.appTitle,
        fontFamily: fontFamily,
        locale: locale,
      );
      parts.add('$brandName — ${l10n.reflectionShareMotto}');
    }

    return parts.join('\n\n').trim();
  }

  @override
  Widget build(BuildContext context) {
    final p = _palette();
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context);
    final localeCode = locale.languageCode;
    final hasTitle = showTitle && (entry.title?.trim().isNotEmpty ?? false);
    final hasBody = entry.text.trim().isNotEmpty;
    final metaItems = <String>[
      if (showPrayer && (entry.prayerPhaseName?.isNotEmpty ?? false))
        entry.prayerPhaseName!,
      if (showProject && (entry.linkedContextTitle?.isNotEmpty ?? false))
        entry.linkedContextTitle!,
      if (showDate)
        DateFormat('d MMM yyyy', localeCode).format(entry.createdAt),
    ];

    final cardContent = Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: p.bgColors,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: p.borderColor, width: 1.1),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: 24,
        vertical: ratio == ReflectionShareRatio.story ? 36 : 24,
      ),
      child: Column(
        mainAxisSize: ratio == ReflectionShareRatio.auto
            ? MainAxisSize.min
            : MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (ratio != ReflectionShareRatio.auto) const Spacer(flex: 1),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Icon(
              Icons.format_quote_rounded,
              size: 30,
              color: p.accentColor.withValues(alpha: 0.72),
            ),
          ),
          const SizedBox(height: 8),
          if (hasTitle) ...[
            Text(
              entry.title!.trim(),
              style: AppTypography.previewStyleFor(
                fontFamily,
                fontSize: ratio == ReflectionShareRatio.story ? 21 : 18.5,
                fontWeight: FontWeight.w800,
                color: p.textColor,
              ),
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 10),
          ],
          if (hasBody)
            Text(
              entry.text.trim(),
              style: AppTypography.previewStyleFor(
                fontFamily,
                fontSize: ratio == ReflectionShareRatio.story ? 16 : 14.5,
                fontWeight: FontWeight.w500,
                color: p.textColor.withValues(alpha: 0.92),
              ).copyWith(height: 1.72),
              textAlign: TextAlign.start,
            ),
          if (showMood && entry.moods.isNotEmpty) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final mood in entry.moods)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: p.chipBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      AppMoods.localizedLabel(context, mood),
                      style: AppTypography.previewStyleFor(
                        fontFamily,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: p.accentColor,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          if (ratio != ReflectionShareRatio.auto)
            const Spacer(flex: 2)
          else
            const SizedBox(height: 20),
          if (metaItems.isNotEmpty || showBrand) ...[
            Container(
              height: 0.7,
              color: p.borderColor.withValues(alpha: 0.65),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (metaItems.isNotEmpty)
                  Expanded(
                    child: Text(
                      metaItems.join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.previewStyleFor(
                        fontFamily,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: p.mutedColor,
                      ),
                    ),
                  )
                else
                  const Spacer(),
                if (showBrand) ...[
                  const SizedBox(width: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      'assets/app_icon.png',
                      width: 20,
                      height: 20,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppTypography.kashidaDisplay(
                          l10n.appTitle,
                          fontFamily: fontFamily,
                          locale: locale,
                        ),
                        semanticsLabel: l10n.appTitle,
                        style: AppTypography.previewStyleFor(
                          fontFamily,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: p.accentColor,
                        ),
                      ),
                      Text(
                        'al-ribat.pages.dev',
                        textDirection: TextDirection.ltr,
                        style: AppTypography.previewStyleFor(
                          fontFamily,
                          fontSize: 8.5,
                          fontWeight: FontWeight.w500,
                          color: p.mutedColor.withValues(alpha: 0.78),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
            if (showBrand) ...[
              const SizedBox(height: 8),
              Text(
                l10n.reflectionShareMotto,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.previewStyleFor(
                  fontFamily,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: p.mutedColor.withValues(alpha: 0.76),
                ),
              ),
            ],
          ],
        ],
      ),
    );

    return switch (ratio) {
      ReflectionShareRatio.auto => cardContent,
      ReflectionShareRatio.square => AspectRatio(
          aspectRatio: 1.0,
          child: cardContent,
        ),
      ReflectionShareRatio.story => AspectRatio(
          aspectRatio: 9 / 14,
          child: cardContent,
        ),
    };
  }
}
