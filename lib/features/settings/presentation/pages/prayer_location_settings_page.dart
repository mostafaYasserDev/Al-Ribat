import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../application/providers.dart';
import '../../../../core/errors/error_reporter.dart';
import '../../../../core/ui_feedback.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../../prayer/data/location_search_service.dart';
import '../../../prayer/data/prayer_repository_impl.dart';
import '../../../prayer/domain/location_prayer_defaults.dart';
import '../../../prayer/presentation/widgets/manual_location_dialog.dart';
import '../widgets/settings_ui_components.dart';

String prayerMethodLabel(
  PrayerCalculationMethod method,
  AppLocalizations l10n,
) {
  switch (method) {
    case PrayerCalculationMethod.muslimWorldLeague:
      return l10n.prayerMethodMwl;
    case PrayerCalculationMethod.egyptian:
      return l10n.prayerMethodEgyptian;
    case PrayerCalculationMethod.karachi:
      return l10n.prayerMethodKarachi;
    case PrayerCalculationMethod.ummAlQura:
      return l10n.prayerMethodUmmAlQura;
    case PrayerCalculationMethod.dubai:
      return l10n.prayerMethodDubai;
  }
}

String prayerMethodShortLabel(
  PrayerCalculationMethod method,
  AppLocalizations l10n,
) {
  switch (method) {
    case PrayerCalculationMethod.muslimWorldLeague:
      return l10n.prayerMethodMwl;
    case PrayerCalculationMethod.egyptian:
      return l10n.prayerMethodEgyptianShort;
    case PrayerCalculationMethod.karachi:
      return l10n.prayerMethodKarachiShort;
    case PrayerCalculationMethod.ummAlQura:
      return l10n.prayerMethodUmmAlQura;
    case PrayerCalculationMethod.dubai:
      return l10n.prayerMethodDubai;
  }
}

class PrayerLocationSettingsPage extends ConsumerStatefulWidget {
  const PrayerLocationSettingsPage({super.key});

  @override
  ConsumerState<PrayerLocationSettingsPage> createState() =>
      _PrayerLocationSettingsPageState();
}

class _PrayerLocationSettingsPageState
    extends ConsumerState<PrayerLocationSettingsPage> {
  final _searchController = TextEditingController();
  bool _searching = false;
  List<LocationSearchResult> _addressResults = const [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _onModeChanged(
    AppSettings settings,
    PrayerLocationMode mode,
  ) async {
    if (mode == PrayerLocationMode.manual) {
      await ref.read(settingsProvider.notifier).updateSettings(
            settings.copyWith(prayerLocationMode: mode),
          );
      return;
    }

    final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
    if (isMobile) {
      try {
        final enabled = await Geolocator.isLocationServiceEnabled();
        if (!enabled) {
          if (mounted) {
            appSnack(context, AppLocalizations.of(context).locGpsDisabled);
          }
          return;
        }
      } catch (e) {
        reportError('Settings location service check', e);
      }
    }

    LocationPermission permission;
    try {
      permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
    } catch (e) {
      reportError('Settings location permission', e);
      if (!isMobile) {
        await ref.read(settingsProvider.notifier).updateSettings(
              settings.copyWith(prayerLocationMode: mode),
            );
        if (mounted) {
          appSnack(context, AppLocalizations.of(context).locDesktopApprox);
        }
        return;
      }
      if (mounted) {
        appSnack(context, AppLocalizations.of(context).locUnavailableUseManual);
      }
      return;
    }

    if (isMobile && permission == LocationPermission.deniedForever) {
      if (mounted) {
        appSnack(
          context,
          AppLocalizations.of(context).locPermissionDeniedForever,
        );
      }
      return;
    }
    if (isMobile && permission == LocationPermission.denied) {
      if (mounted) {
        appSnack(context, AppLocalizations.of(context).locPermissionDenied);
      }
      return;
    }

    final cachedGps = PrayerRepositoryImpl.cachedGpsCoordinates();
    final updated = settings.copyWith(prayerLocationMode: mode);
    if (cachedGps != null) {
      final smart = LocationPrayerDefaults.infer(
        latitude: cachedGps.latitude,
        longitude: cachedGps.longitude,
      );
      await ref.read(settingsProvider.notifier).updateSettings(
            updated.copyWith(
              prayerMethod: smart.method,
              asrMadhab: smart.madhab,
            ),
          );
    } else {
      await ref.read(settingsProvider.notifier).updateSettings(updated);
    }
    ref.invalidate(todayPrayerScheduleProvider);
    ref.invalidate(prayerScheduleProvider);
  }

  Future<void> _refreshAutomaticLocation(AppSettings settings) async {
    ref.invalidate(todayPrayerScheduleProvider);
    ref.invalidate(prayerScheduleProvider);
    final schedule = await ref.read(prayerScheduleProvider.future);
    final cachedGps = PrayerRepositoryImpl.cachedGpsCoordinates();
    if (!mounted) return;
    if (cachedGps != null) {
      appSnack(
        context,
        AppLocalizations.of(context).locUpdatedCoords(
          cachedGps.latitude.toStringAsFixed(2),
          cachedGps.longitude.toStringAsFixed(2),
        ),
      );
    } else if (schedule.today.isNotEmpty) {
      appSnack(context, AppLocalizations.of(context).locUpdatedSchedule);
    }
  }

  Future<void> _runSearch(AppSettings settings) async {
    final q = _searchController.text.trim();
    if (q.isEmpty) return;
    setState(() => _searching = true);
    try {
      final results = await LocationSearchService.searchPlaces(q);
      if (!mounted) return;
      if (results.isEmpty) {
        setState(() => _addressResults = const []);
        appSnack(context, AppLocalizations.of(context).locSearchNotFound);
        return;
      }
      setState(() => _addressResults = results);
    } catch (e) {
      if (mounted) {
        setState(() => _addressResults = const []);
        appError(
          context,
          e,
          fallback: AppLocalizations.of(context).locSearchFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _searching = false);
    }
  }

  Future<void> _applyLocationResult(
    LocationSearchResult result,
    AppSettings settings,
  ) async {
    final label = result.fullLabel;
    final smart = LocationPrayerDefaults.infer(
      locationLabel: label,
      latitude: result.latitude,
      longitude: result.longitude,
    );
    await ref.read(settingsProvider.notifier).updateSettings(
          settings.copyWith(
            prayerLocationMode: PrayerLocationMode.manual,
            manualLatitude: result.latitude,
            manualLongitude: result.longitude,
            manualLocationLabel: label,
            prayerMethod: smart.method,
            asrMadhab: smart.madhab,
          ),
        );
    HapticFeedback.mediumImpact();
    if (mounted) {
      final l10n = AppLocalizations.of(context);
      setState(() => _addressResults = const []);
      appSnack(
        context,
        l10n.locSetSnack(label, prayerMethodShortLabel(smart.method, l10n)),
      );
    }
  }

  Future<void> _pickFromPopularDialog(AppSettings settings) async {
    final picked = await showManualLocationPickerDialog(context);
    if (picked == null || !mounted) return;
    final smart = LocationPrayerDefaults.infer(
      locationLabel: picked.$2,
      latitude: picked.$1.latitude,
      longitude: picked.$1.longitude,
    );
    await ref.read(settingsProvider.notifier).updateSettings(
          settings.copyWith(
            prayerLocationMode: PrayerLocationMode.manual,
            manualLatitude: picked.$1.latitude,
            manualLongitude: picked.$1.longitude,
            manualLocationLabel: picked.$2,
            prayerMethod: smart.method,
            asrMadhab: smart.madhab,
          ),
        );
    HapticFeedback.mediumImpact();
    if (mounted) {
      final l10n = AppLocalizations.of(context);
      appSnack(
        context,
        l10n.locSetSnack(picked.$2, prayerMethodShortLabel(smart.method, l10n)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isManual = settings.prayerLocationMode == PrayerLocationMode.manual;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            FrostedSettingsSliverAppBar(
              title: l10n.settingsPrayerLocationTitle,
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SettingsSectionHeader(
                    title: l10n.locSourceHeader,
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 8),
                  ),
                  SettingsGroupCard(
                    dividerIndent: 16,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            AnimatedSegmentedControl<PrayerLocationMode>(
                              options: [
                                SegmentOption(
                                  value: PrayerLocationMode.automatic,
                                  label: l10n.locModeAuto,
                                  icon: Icons.my_location_rounded,
                                ),
                                SegmentOption(
                                  value: PrayerLocationMode.manual,
                                  label: l10n.locModeManual,
                                  icon: Icons.travel_explore_rounded,
                                ),
                              ],
                              selected: settings.prayerLocationMode,
                              onChanged: (mode) =>
                                  _onModeChanged(settings, mode),
                            ),
                            AnimatedSize(
                              duration: const Duration(milliseconds: 280),
                              curve: Curves.easeOutCubic,
                              alignment: Alignment.topCenter,
                              child: isManual
                                  ? _buildManualLocationBody(
                                      theme,
                                      l10n,
                                      settings,
                                    )
                                  : _buildAutomaticLocationBody(
                                      theme,
                                      l10n,
                                      settings,
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SettingsSectionHeader(title: l10n.locAsrMadhabHeader),
                  SettingsGroupCard(
                    dividerIndent: 16,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: AnimatedSegmentedControl<AsrMadhab>(
                          options: [
                            SegmentOption(
                              value: AsrMadhab.shafi,
                              label: l10n.locMadhabShafi,
                            ),
                            SegmentOption(
                              value: AsrMadhab.hanafi,
                              label: l10n.locMadhabHanafi,
                            ),
                          ],
                          selected: settings.asrMadhab,
                          onChanged: (madhab) async {
                            await ref
                                .read(settingsProvider.notifier)
                                .updateSettings(
                                  settings.copyWith(asrMadhab: madhab),
                                );
                          },
                        ),
                      ),
                    ],
                  ),
                  SettingsSectionFooter(text: l10n.locMadhabFooter),
                  SettingsSectionHeader(title: l10n.locMethodHeader),
                  SettingsGroupCard(
                    dividerIndent: 20,
                    children: PrayerCalculationMethod.values.map((method) {
                      final selected = settings.prayerMethod == method;
                      return InkWell(
                        onTap: () async {
                          if (selected) return;
                          HapticFeedback.selectionClick();
                          await ref
                              .read(settingsProvider.notifier)
                              .updateSettings(
                                settings.copyWith(prayerMethod: method),
                              );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  prayerMethodLabel(method, l10n),
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontSize: 15,
                                    fontWeight: selected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: selected
                                        ? theme.colorScheme.primary
                                        : null,
                                  ),
                                ),
                              ),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                transitionBuilder: (child, anim) =>
                                    ScaleTransition(scale: anim, child: child),
                                child: selected
                                    ? Icon(
                                        Icons.check_circle_rounded,
                                        key: ValueKey(method),
                                        color: theme.colorScheme.primary,
                                        size: 22,
                                      )
                                    : const SizedBox(width: 22, height: 22),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  SettingsSectionFooter(text: l10n.locMethodFooter),
                  const SizedBox(height: 36),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAutomaticLocationBody(
    ThemeData theme,
    AppLocalizations l10n,
    AppSettings settings,
  ) {
    final cachedGps = PrayerRepositoryImpl.cachedGpsCoordinates();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                Icons.gps_fixed_rounded,
                size: 16,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  cachedGps != null
                      ? l10n.locCurrentCoords(
                          cachedGps.latitude.toStringAsFixed(3),
                          cachedGps.longitude.toStringAsFixed(3),
                        )
                      : l10n.locAutoHint,
                  style: theme.textTheme.bodySmall,
                ),
              ),
              TextButton.icon(
                onPressed: () => _refreshAutomaticLocation(settings),
                icon: const Icon(Icons.refresh_rounded, size: 16),
                label: Text(l10n.locRefreshBtn),
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildManualLocationBody(
    ThemeData theme,
    AppLocalizations l10n,
    AppSettings settings,
  ) {
    final hasManualCoords =
        settings.manualLatitude != null && settings.manualLongitude != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 14),
        if (!hasManualCoords) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.orange.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  size: 18,
                  color: Colors.orange,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.locNoCityWarning,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.orange.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ] else if (settings.manualLocationLabel != null) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.location_on_rounded,
                  size: 18,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        settings.manualLocationLabel!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (settings.manualLatitude != null &&
                          settings.manualLongitude != null)
                        Text(
                          '${settings.manualLatitude!.toStringAsFixed(4)}, ${settings.manualLongitude!.toStringAsFixed(4)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 11.5,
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
        TextField(
          controller: _searchController,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => _runSearch(settings),
          decoration: InputDecoration(
            hintText: l10n.locSearchHint,
            prefixIcon: const Icon(Icons.search_rounded, size: 20),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close_rounded, size: 18),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _addressResults = const []);
                    },
                  )
                : null,
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: _searching ? null : () => _runSearch(settings),
                icon: _searching
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.search_rounded, size: 18),
                label: Text(_searching ? l10n.locSearching : l10n.locSearchBtn),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton.icon(
              onPressed: () => _pickFromPopularDialog(settings),
              icon: const Icon(Icons.location_city_rounded, size: 18),
              label: Text(l10n.locPopularCitiesBtn),
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
        if (_addressResults.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            l10n.locPickResultLabel,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          ..._addressResults.map((result) {
            return ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.place_outlined,
                color: theme.colorScheme.primary,
              ),
              title: Text(
                result.name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                result.subtitle.isNotEmpty
                    ? result.subtitle
                    : '${result.latitude.toStringAsFixed(4)}, ${result.longitude.toStringAsFixed(4)}',
              ),
              onTap: () => _applyLocationResult(result, settings),
            );
          }),
        ],
      ],
    );
  }
}
