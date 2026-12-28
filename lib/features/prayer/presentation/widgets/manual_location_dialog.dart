import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/prayer/domain/location_prayer_defaults.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../application/location_search_facade.dart';

/// Polished Apple/Telegram bottom-sheet city picker with search on top,
/// concise locale-aware popular cities, instant local filtering, and automatic
/// regional calculation-method preview.
Future<(Location, String)?> showManualLocationPickerDialog(
  BuildContext context,
) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  return showModalBottomSheet<(Location, String)>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: isDark
        ? const Color(0xFF0E1726)
        : Theme.of(context).scaffoldBackgroundColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDesignTokens.radiusSheet),
      ),
    ),
    builder: (_) => const _ManualLocationSheet(),
  );
}

class _ManualLocationSheet extends StatefulWidget {
  const _ManualLocationSheet();

  @override
  State<_ManualLocationSheet> createState() => _ManualLocationSheetState();
}

class _ManualLocationSheetState extends State<_ManualLocationSheet> {
  final TextEditingController _controller = TextEditingController();
  bool _loading = false;
  bool _searchedOnce = false;
  List<LocationSearchResult> _results = const [];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _shortMethodLabel(
    AppLocalizations l10n,
    PrayerCalculationMethod method,
  ) =>
      switch (method) {
        PrayerCalculationMethod.egyptian => l10n.prayerMethodEgyptianShort,
        PrayerCalculationMethod.ummAlQura => l10n.prayerMethodUmmAlQura,
        PrayerCalculationMethod.karachi => l10n.prayerMethodKarachiShort,
        PrayerCalculationMethod.dubai => l10n.prayerMethodDubai,
        PrayerCalculationMethod.muslimWorldLeague => l10n.prayerMethodMwl,
      };

  Future<void> _search() async {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    HapticFeedback.selectionClick();
    setState(() {
      _loading = true;
      _searchedOnce = true;
    });
    try {
      final found = await LocationSearchService.searchPlaces(q);
      if (mounted) setState(() => _results = found);
    } catch (e) {
      if (mounted) {
        setState(() => _results = const []);
        appError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _pick(double lat, double lng, String label) {
    HapticFeedback.lightImpact();
    final loc = Location(
      latitude: lat,
      longitude: lng,
      timestamp: DateTime.now(),
    );
    Navigator.pop(context, (loc, label));
  }

  List<CityPreset> _matchingLocalPresets(String query, String langCode) {
    final localeList = LocationSearchService.popularCitiesForLocale(langCode);
    if (query.isEmpty) return localeList;
    final lower = query.toLowerCase();
    return LocationSearchService.popularCities
        .where((c) {
          return c.name.toLowerCase().contains(lower) ||
              c.country.toLowerCase().contains(lower) ||
              c.aliases.any((a) => a.toLowerCase().contains(lower));
        })
        .take(6)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final langCode = Localizations.localeOf(context).languageCode;
    final query = _controller.text.trim();
    final localMatches = _matchingLocalPresets(query, langCode);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Directionality(
      textDirection: Directionality.of(context),
      child: FractionallySizedBox(
        heightFactor: 0.80,
        child: Padding(
          padding: EdgeInsets.only(bottom: bottomInset),
          child: Column(
            children: [
              const SizedBox(height: 10),
              // Subtle grab handle
              Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: colorScheme.onSurface.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 6),
              // Clean sheet header
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 12, 8),
                child: Row(
                  children: [
                    const SquircleIconBadge(
                      icon: Icons.location_on_rounded,
                      color: Color(0xFF0A84FF),
                      size: 38,
                      iconSize: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.locManualTitle,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded, size: 22),
                      tooltip: l10n.actionCancel,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              // Search field right at the top
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.06)
                        : colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.search,
                    onChanged: (_) => setState(() {
                      if (_controller.text.trim().isEmpty) {
                        _searchedOnce = false;
                        _results = const [];
                      }
                    }),
                    onSubmitted: (_) => _search(),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: l10n.locSearchExample,
                      hintStyle: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.45),
                        fontSize: 13,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        size: 20,
                        color: colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                      suffixIcon: _loading
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : (query.isEmpty
                              ? null
                              : IconButton(
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    size: 18,
                                  ),
                                  onPressed: () {
                                    _controller.clear();
                                    setState(() {
                                      _searchedOnce = false;
                                      _results = const [];
                                    });
                                  },
                                )),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                  children: [
                    if (localMatches.isNotEmpty) ...[
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(4, 2, 4, 8),
                        child: Text(
                          l10n.locPopularCities,
                          style: theme.textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color:
                                colorScheme.onSurface.withValues(alpha: 0.56),
                          ),
                        ),
                      ),
                      InsetGroupedCard(
                        borderRadius: 20,
                        child: Column(
                          children: [
                            for (var i = 0; i < localMatches.length; i++) ...[
                              if (i > 0)
                                Divider(
                                  height: AppDesignTokens.hairline,
                                  thickness: AppDesignTokens.hairline,
                                  indent: 62,
                                  color: AppDesignTokens.hairlineColor(context),
                                ),
                              Builder(
                                builder: (_) {
                                  final c = localMatches[i];
                                  final label = '${c.name}، ${c.country}';
                                  final inferred = LocationPrayerDefaults.infer(
                                    locationLabel: label,
                                    latitude: c.latitude,
                                    longitude: c.longitude,
                                  );
                                  return _CityRow(
                                    icon: Icons.location_city_rounded,
                                    color: const Color(0xFF0A84FF),
                                    title: c.name,
                                    subtitle: c.country,
                                    badge: _shortMethodLabel(
                                      l10n,
                                      inferred.method,
                                    ),
                                    onTap: () =>
                                        _pick(c.latitude, c.longitude, label),
                                  );
                                },
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                    if (_results.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      InsetGroupedCard(
                        borderRadius: 20,
                        child: Column(
                          children: [
                            for (var i = 0; i < _results.length; i++) ...[
                              if (i > 0)
                                Divider(
                                  height: AppDesignTokens.hairline,
                                  thickness: AppDesignTokens.hairline,
                                  indent: 62,
                                  color: AppDesignTokens.hairlineColor(context),
                                ),
                              Builder(
                                builder: (_) {
                                  final r = _results[i];
                                  final inferred = LocationPrayerDefaults.infer(
                                    locationLabel: r.fullLabel,
                                    latitude: r.latitude,
                                    longitude: r.longitude,
                                  );
                                  return _CityRow(
                                    icon: Icons.place_rounded,
                                    color: const Color(0xFF10B981),
                                    title: r.name,
                                    subtitle: r.subtitle.isNotEmpty
                                        ? r.subtitle
                                        : '${r.latitude.toStringAsFixed(3)}, ${r.longitude.toStringAsFixed(3)}',
                                    badge: _shortMethodLabel(
                                      l10n,
                                      inferred.method,
                                    ),
                                    onTap: () => _pick(
                                      r.latitude,
                                      r.longitude,
                                      r.fullLabel,
                                    ),
                                  );
                                },
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                    if (_searchedOnce &&
                        !_loading &&
                        _results.isEmpty &&
                        localMatches.isEmpty) ...[
                      const SizedBox(height: 24),
                      InsetGroupedCard(
                        borderRadius: 20,
                        padding: const EdgeInsets.all(22),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 32,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.4),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              l10n.locNoResults,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.65),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CityRow extends StatelessWidget {
  const _CityRow({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String badge;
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
              SquircleIconBadge(
                icon: icon,
                color: color,
                size: 38,
                iconSize: 19,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.56),
                        fontSize: 11.5,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badge,
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: color,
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
