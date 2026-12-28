import 'dart:io';
import 'dart:ui' show lerpDouble;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/app_failure.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/theme/app_typography.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/prayer/domain/location_prayer_defaults.dart';
import 'package:al_ribat/features/prayer/presentation/widgets/manual_location_dialog.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/services/app_permissions.dart';
import 'widgets/onboarding_ambient_backdrop.dart';
import 'widgets/onboarding_scenes.dart';

/// Persistence helper for first-run onboarding state.
abstract final class OnboardingStorage {
  static const String seenKey = 'has_seen_onboarding_v1';

  /// Returns `true` if onboarding should be shown on this launch.
  /// Existing users with saved data automatically bypass first-run intro.
  static bool shouldShow() {
    if (!Hive.isBoxOpen('meta_box')) return false;
    final meta = Hive.box<String>('meta_box');
    if (meta.get(seenKey) == 'true') return false;
    final hasActivities = Hive.isBoxOpen('activities_box') &&
        Hive.box<String>('activities_box').isNotEmpty;
    final hasSettings = meta.containsKey('settings');
    if (hasActivities || hasSettings) {
      meta.put(seenKey, 'true');
      return false;
    }
    return true;
  }

  static Future<void> markSeen() async {
    if (!Hive.isBoxOpen('meta_box')) return;
    await Hive.box<String>('meta_box').put(seenKey, 'true');
  }
}

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
    this.isReplay = false,
  });

  final VoidCallback onComplete;
  final bool isReplay;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  static const int _pageCount = 5;

  final PageController _pageController = PageController();
  late final AnimationController _ambientTicker;
  double _pageOffset = 0.0;
  int _currentIndex = 0;
  bool _locationDone = false;
  bool _notifDone = false;

  @override
  void initState() {
    super.initState();
    _ambientTicker = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    );
    _pageController.addListener(() {
      if (!mounted) return;
      final next = _pageController.page ?? 0.0;
      setState(() => _pageOffset = next);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final disabled = MediaQuery.disableAnimationsOf(context);
    if (!disabled) {
      if (!_ambientTicker.isAnimating) {
        _ambientTicker.repeat();
      }
    } else {
      _ambientTicker.stop();
    }
  }

  @override
  void dispose() {
    _ambientTicker.dispose();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    HapticFeedback.mediumImpact();
    if (!widget.isReplay) {
      await OnboardingStorage.markSeen();
    }
    widget.onComplete();
  }

  void _next() {
    HapticFeedback.selectionClick();
    if (_currentIndex >= _pageCount - 1) {
      _finish();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 420),
      curve: Curves.easeOutCubic,
    );
  }

  void _skip() {
    HapticFeedback.selectionClick();
    _finish();
  }

  Future<void> _enableLocation() async {
    HapticFeedback.lightImpact();
    var ok = false;
    var permanentlyDenied = false;
    var serviceDisabled = false;
    try {
      final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
      if (isMobile) {
        final serviceEnabled = await Geolocator.isLocationServiceEnabled();
        if (!serviceEnabled) {
          serviceDisabled = true;
        } else {
          var perm = await Geolocator.checkPermission();
          if (perm == LocationPermission.denied) {
            perm = await Geolocator.requestPermission();
          }
          permanentlyDenied = perm == LocationPermission.deniedForever;
          ok = perm == LocationPermission.always ||
              perm == LocationPermission.whileInUse;
        }
      } else {
        ok = true;
      }
      if (ok) {
        final settings =
            ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
        await ref.read(settingsProvider.notifier).updateSettings(
              settings.copyWith(
                  prayerLocationMode: PrayerLocationMode.automatic),
            );
        ref.invalidate(todayPrayerScheduleProvider);
        ref.invalidate(prayerScheduleProvider);
      }
    } catch (e, st) {
      reportError('OnboardingScreen.enableLocation', e, st);
      if (mounted) {
        appSnack(context, AppFailure.from(e).userMessage, isError: true);
      }
      return;
    }
    if (!mounted) return;
    if (ok) {
      setState(() => _locationDone = true);
    } else if (serviceDisabled) {
      appSnack(
        context,
        AppLocalizations.of(context).locGpsDisabled,
        isError: true,
        actionLabel: AppLocalizations.of(context).navSettings,
        onAction: Geolocator.openLocationSettings,
      );
    } else if (permanentlyDenied) {
      appSnack(
        context,
        AppLocalizations.of(context).locPermissionDeniedForever,
        isError: true,
        actionLabel: AppLocalizations.of(context).navSettings,
        onAction: openAppSettings,
      );
    } else {
      appSnack(
        context,
        AppLocalizations.of(context).locPermissionDenied,
        isError: true,
      );
    }
  }

  Future<void> _pickManualLocation() async {
    HapticFeedback.selectionClick();
    final picked = await showManualLocationPickerDialog(context);
    if (picked == null || !mounted) return;
    final cur = ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final smart = LocationPrayerDefaults.infer(
      locationLabel: picked.$2,
      latitude: picked.$1.latitude,
      longitude: picked.$1.longitude,
    );
    await ref.read(settingsProvider.notifier).updateSettings(
          cur.copyWith(
            prayerLocationMode: PrayerLocationMode.manual,
            manualLatitude: picked.$1.latitude,
            manualLongitude: picked.$1.longitude,
            manualLocationLabel: picked.$2,
            prayerMethod: smart.method,
            asrMadhab: smart.madhab,
          ),
        );
    ref.invalidate(todayPrayerScheduleProvider);
    ref.invalidate(prayerScheduleProvider);
    if (mounted) setState(() => _locationDone = true);
  }

  Future<void> _enableNotifications() async {
    HapticFeedback.lightImpact();
    var granted = false;
    var permanentlyDenied = false;
    try {
      await AppPermissions.requestNotificationIfNeeded();
      if (!kIsWeb &&
          (Platform.isAndroid || Platform.isIOS || Platform.isMacOS)) {
        final status = await Permission.notification.status;
        granted = status.isGranted;
        permanentlyDenied = status.isPermanentlyDenied;
      } else {
        granted = true;
      }
      if (granted) {
        final settings =
            ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
        await ref.read(settingsProvider.notifier).updateSettings(
              settings.copyWith(notificationsEnabled: true),
            );
      }
    } catch (e, st) {
      reportError('OnboardingScreen.enableNotifications', e, st);
      if (mounted) {
        appSnack(context, AppFailure.from(e).userMessage, isError: true);
      }
      return;
    }
    if (!mounted) return;
    if (granted) {
      setState(() => _notifDone = true);
    } else if (permanentlyDenied) {
      appSnack(
        context,
        AppLocalizations.of(context).notifPermissionNeeded,
        isError: true,
        actionLabel: AppLocalizations.of(context).navSettings,
        onAction: openAppSettings,
      );
    } else {
      appSnack(
        context,
        AppLocalizations.of(context).notifPermissionNeeded,
        isError: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final locale = Localizations.localeOf(context);
    final fontFamily = ref.watch(settingsProvider).valueOrNull?.fontFamily ??
        AppFontFamily.thmanyah;
    final isLast = _currentIndex == _pageCount - 1;

    final pageTitles = [
      AppTypography.kashidaDisplay(
        l10n.onboardingS1Title,
        fontFamily: fontFamily,
        locale: locale,
      ),
      l10n.onboardingS2Title,
      l10n.onboardingS3Title,
      l10n.onboardingS4Title,
      l10n.onboardingS5Title,
    ];
    final pageBodies = [
      l10n.onboardingS1Body,
      l10n.onboardingS2Body,
      l10n.onboardingS3Body,
      l10n.onboardingS4Body,
      l10n.onboardingS5Body,
    ];

    const pageAccents = [
      Color(0xFF1F6F4A),
      Color(0xFF0A84FF),
      Color(0xFF5856D6),
      Color(0xFF7C3AED),
      Color(0xFF10B981),
    ];
    final activeAccent = pageAccents[_currentIndex.clamp(0, _pageCount - 1)];

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Stack(
          fit: StackFit.expand,
          children: [
            OnboardingAmbientBackdrop(
              pageOffset: _pageOffset,
              isDark: isDark,
            ),
            SafeArea(
              child: Column(
                children: [
                  // Minimal top bar with Skip action
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
                    child: Row(
                      children: [
                        if (widget.isReplay)
                          IconButton(
                            onPressed: _finish,
                            icon: const Icon(Icons.close_rounded),
                            tooltip: l10n.actionCancel,
                          )
                        else
                          const SizedBox(width: 48),
                        const Spacer(),
                        if (!isLast)
                          TextButton(
                            onPressed: _skip,
                            child: Text(
                              l10n.onboardingSkip,
                              style: theme.textTheme.labelLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colorScheme.onSurface
                                    .withValues(alpha: 0.6),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Interactive Parallax PageView
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      itemCount: _pageCount,
                      onPageChanged: (idx) {
                        HapticFeedback.selectionClick();
                        setState(() => _currentIndex = idx);
                      },
                      itemBuilder: (context, idx) {
                        final delta = (idx - _pageOffset).clamp(-1.5, 1.5);
                        final visibility =
                            (1.0 - delta.abs() * 0.45).clamp(0.0, 1.0);
                        return AnimatedBuilder(
                          animation: _ambientTicker,
                          builder: (_, __) {
                            final pulse = _ambientTicker.value;
                            final visual = switch (idx) {
                              0 => OnboardingLogoScene(
                                  pulse: pulse,
                                  accent: pageAccents[0],
                                ),
                              1 => OnboardingFocusAndReflectionsScene(
                                  pageDelta: delta,
                                  pulse: pulse,
                                ),
                              2 => OnboardingProjectsShareScene(
                                  pageDelta: delta,
                                  pulse: pulse,
                                ),
                              3 => OnboardingPrivacyScene(pulse: pulse),
                              _ => OnboardingSetupScene(
                                  locationDone: _locationDone,
                                  notifDone: _notifDone,
                                  onTapLocationAuto: _enableLocation,
                                  onTapLocationManual: _pickManualLocation,
                                  onTapNotif: _enableNotifications,
                                ),
                            };
                            return Center(
                              child: SingleChildScrollView(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 26),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Transform.translate(
                                      offset: Offset(delta * 36, 0),
                                      child: Transform.scale(
                                        scale: 0.92 + (0.08 * visibility),
                                        child: Opacity(
                                          opacity: visibility,
                                          child: visual,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 36),
                                    Transform.translate(
                                      offset: Offset(delta * 18, 0),
                                      child: Opacity(
                                        opacity: visibility,
                                        child: Text(
                                          pageTitles[idx],
                                          textAlign: TextAlign.center,
                                          semanticsLabel: idx == 0
                                              ? l10n.onboardingS1Title
                                              : null,
                                          style: theme.textTheme.headlineSmall
                                              ?.copyWith(
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: -0.2,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Opacity(
                                      opacity: visibility,
                                      child: Text(
                                        pageBodies[idx],
                                        textAlign: TextAlign.center,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                          height: 1.55,
                                          color: colorScheme.onSurface
                                              .withValues(alpha: 0.68),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),

                  // Bottom Apple morphing indicator + primary CTA
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                    child: Column(
                      children: [
                        _MorphingWormIndicator(
                          count: _pageCount,
                          pageOffset: _pageOffset,
                          activeColor: activeAccent,
                          inactiveColor:
                              colorScheme.onSurface.withValues(alpha: 0.16),
                        ),
                        const SizedBox(height: 24),
                        AnimatedContainer(
                          duration: AppDesignTokens.normal,
                          curve: AppDesignTokens.easeOut,
                          height: 52,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: activeAccent,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: isDark
                                ? null
                                : [
                                    BoxShadow(
                                      color:
                                          activeAccent.withValues(alpha: 0.28),
                                      blurRadius: 16,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: _next,
                              child: Center(
                                child: Text(
                                  isLast
                                      ? l10n.onboardingStart
                                      : l10n.onboardingNext,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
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

class _MorphingWormIndicator extends StatelessWidget {
  const _MorphingWormIndicator({
    required this.count,
    required this.pageOffset,
    required this.activeColor,
    required this.inactiveColor,
  });

  final int count;
  final double pageOffset;
  final Color activeColor;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final dist = (pageOffset - i).abs().clamp(0.0, 1.0);
        final width = lerpDouble(26.0, 8.0, dist)!;
        final color = Color.lerp(activeColor, inactiveColor, dist)!;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: width,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}
