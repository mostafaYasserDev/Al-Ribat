import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive_flutter/hive_flutter.dart' show Box;

import 'package:al_ribat/application/providers.dart';
import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/prayer/domain/location_prayer_defaults.dart';
import 'package:al_ribat/features/prayer/presentation/widgets/manual_location_dialog.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/features/settings/presentation/widgets/settings_ui_components.dart';
import 'package:al_ribat/services/app_permissions.dart';

Future<void> showLocationModeDialog(BuildContext context, WidgetRef ref) async {
  final box = ref.read(metaBoxProvider);
  if (box.get('location_pref_v1') == '1') return;

  await showGeneralDialog<void>(
    context: context,
    barrierDismissible: false,
    barrierLabel: 'location_setup',
    barrierColor: Colors.black.withValues(alpha: 0.42),
    transitionDuration: const Duration(milliseconds: 320),
    pageBuilder: (ctx, _, __) => _OnboardingLocationCard(
      parentContext: context,
      ref: ref,
      box: box,
    ),
    transitionBuilder: (ctx, anim, _, child) {
      final curved = CurvedAnimation(
        parent: anim,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeInCubic,
      );
      return BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10 * anim.value,
          sigmaY: 10 * anim.value,
        ),
        child: FadeTransition(
          opacity: anim,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.90, end: 1.0).animate(curved),
            child: child,
          ),
        ),
      );
    },
  );
}

class _OnboardingLocationCard extends StatefulWidget {
  const _OnboardingLocationCard({
    required this.parentContext,
    required this.ref,
    required this.box,
  });

  final BuildContext parentContext;
  final WidgetRef ref;
  final Box<String> box;

  @override
  State<_OnboardingLocationCard> createState() =>
      _OnboardingLocationCardState();
}

class _OnboardingLocationCardState extends State<_OnboardingLocationCard> {
  String? _errorMessage;
  bool _busy = false;
  bool _enableNotifications = true;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Material(
            color: Colors.transparent,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
              decoration: BoxDecoration(
                color: theme.cardColor.withValues(alpha: 0.96),
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: colorScheme.primary.withValues(alpha: 0.16),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.22),
                    blurRadius: 32,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SettingsIconBadge(
                    icon: Icons.mosque_rounded,
                    color: Color(0xFF0F3D2E),
                    size: 54,
                    iconSize: 28,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.welcomeTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.welcomeLocBody,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.68),
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF3B30).withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFD92D20),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.onSurface.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.notifications_active_rounded,
                          size: 18,
                          color: _enableNotifications
                              ? const Color(0xFFFF9500)
                              : colorScheme.onSurface.withValues(alpha: 0.45),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.onboardingEnableNotif,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                        Switch.adaptive(
                          value: _enableNotifications,
                          onChanged: _busy
                              ? null
                              : (v) {
                                  HapticFeedback.selectionClick();
                                  setState(() => _enableNotifications = v);
                                },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  PressableScale(
                    enabled: !_busy,
                    onTap: () => _handleAutomatic(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.my_location_rounded,
                            size: 18,
                            color: colorScheme.onPrimary,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              l10n.welcomeLocAuto,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colorScheme.onPrimary,
                                fontWeight: FontWeight.w800,
                                fontSize: 14.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  PressableScale(
                    enabled: !_busy,
                    onTap: () => _handleManual(context),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface.withValues(alpha: 0.07),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_rounded,
                            size: 18,
                            color: colorScheme.onSurface,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              l10n.welcomeLocManual,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: colorScheme.onSurface,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleAutomatic(BuildContext ctx) async {
    final l10n = AppLocalizations.of(ctx);
    HapticFeedback.lightImpact();
    setState(() {
      _errorMessage = null;
      _busy = true;
    });
    final cur =
        widget.ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);

    try {
      if (isMobile) {
        try {
          final enabled = await Geolocator.isLocationServiceEnabled();
          if (!enabled) {
            if (mounted) {
              setState(() {
                _errorMessage = l10n.welcomeGpsDisabled;
              });
            }
            return;
          }
        } catch (e, st) {
          reportError('AppShellLocationDialog.isLocationServiceEnabled', e, st);
        }
      }

      LocationPermission permission;
      try {
        permission = await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          permission = await Geolocator.requestPermission();
        }
      } catch (e) {
        reportError('AppShell location permission', e);
        if (!isMobile) {
          await widget.ref.read(settingsProvider.notifier).updateSettings(
                cur.copyWith(prayerLocationMode: PrayerLocationMode.automatic),
              );
          await widget.box.put('location_pref_v1', '1');
          if (ctx.mounted) Navigator.pop(ctx);
          return;
        }
        if (mounted) {
          setState(() {
            _errorMessage = l10n.welcomeGpsUnavailable;
          });
        }
        return;
      }

      if (isMobile &&
          (permission == LocationPermission.denied ||
              permission == LocationPermission.deniedForever)) {
        if (mounted) {
          setState(() {
            _errorMessage = l10n.welcomeGpsPermission;
          });
        }
        return;
      }

      if (_enableNotifications) {
        try {
          await AppPermissions.requestNotificationIfNeeded();
        } catch (e, st) {
          reportError('AppShellLocationDialog.notifPermission', e, st);
        }
      }
      await widget.ref.read(settingsProvider.notifier).updateSettings(
            cur.copyWith(
              prayerLocationMode: PrayerLocationMode.automatic,
              notificationsEnabled: _enableNotifications,
            ),
          );
      await widget.box.put('location_pref_v1', '1');
      if (ctx.mounted) Navigator.pop(ctx);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _handleManual(BuildContext ctx) async {
    HapticFeedback.selectionClick();
    setState(() => _errorMessage = null);
    final picked = await showManualLocationPickerDialog(ctx);
    if (picked == null) return;
    final cur =
        widget.ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final smart = LocationPrayerDefaults.infer(
      locationLabel: picked.$2,
      latitude: picked.$1.latitude,
      longitude: picked.$1.longitude,
    );
    if (_enableNotifications) {
      try {
        await AppPermissions.requestNotificationIfNeeded();
      } catch (e, st) {
        reportError('AppShellLocationDialog.notifPermission', e, st);
      }
    }
    await widget.ref.read(settingsProvider.notifier).updateSettings(
          cur.copyWith(
            prayerLocationMode: PrayerLocationMode.manual,
            manualLatitude: picked.$1.latitude,
            manualLongitude: picked.$1.longitude,
            manualLocationLabel: picked.$2,
            prayerMethod: smart.method,
            asrMadhab: smart.madhab,
            notificationsEnabled: _enableNotifications,
          ),
        );
    await widget.box.put('location_pref_v1', '1');
    if (ctx.mounted) Navigator.pop(ctx);
    if (widget.parentContext.mounted) {
      appSnack(
        widget.parentContext,
        AppLocalizations.of(widget.parentContext).welcomeLocSetSnack(picked.$2),
      );
    }
  }
}
