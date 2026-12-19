import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../application/providers.dart';
import '../../../../core/errors/error_reporter.dart';
import '../../../../core/ui_feedback.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../../../services/app_permissions.dart';
import '../widgets/settings_ui_components.dart';

class NotificationsTimingSettingsPage extends ConsumerStatefulWidget {
  const NotificationsTimingSettingsPage({super.key});

  @override
  ConsumerState<NotificationsTimingSettingsPage> createState() =>
      _NotificationsTimingSettingsPageState();
}

class _NotificationsTimingSettingsPageState
    extends ConsumerState<NotificationsTimingSettingsPage>
    with WidgetsBindingObserver {
  static const _leadOptions = [5, 10, 15, 20, 25];

  double? _slotDurationDraft;
  bool? _notifGranted;
  bool? _exactAlarmGranted;
  bool? _batteryIgnored;

  bool get _isAndroid => !kIsWeb && Platform.isAndroid;
  bool get _isNotificationsSupported =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS || Platform.isMacOS);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refreshPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermissions();
    }
  }

  Future<void> _refreshPermissions() async {
    if (!_isAndroid) return;
    try {
      final notif = await Permission.notification.isGranted;
      final alarm = await Permission.scheduleExactAlarm.isGranted;
      final battery = await Permission.ignoreBatteryOptimizations.isGranted;
      if (mounted) {
        setState(() {
          _notifGranted = notif;
          _exactAlarmGranted = alarm;
          _batteryIgnored = battery;
        });
      }
    } catch (e, st) {
      reportError('NotificationsTimingSettingsPage.refreshPermissions', e, st);
    }
  }

  Future<void> _onNotificationsToggled(
    AppSettings settings,
    bool value,
  ) async {
    if (value && !_isNotificationsSupported) {
      appSnack(
        context,
        AppLocalizations.of(context).notifPlatformUnsupported,
      );
      return;
    }

    if (value && _isAndroid) {
      await AppPermissions.requestNotificationIfNeeded();
      await _refreshPermissions();
      if (_notifGranted == false) {
        if (mounted) {
          appSnack(
            context,
            AppLocalizations.of(context).notifPermissionNeeded,
          );
        }
        return;
      }
    }

    await ref.read(settingsProvider.notifier).updateSettings(
          settings.copyWith(notificationsEnabled: value),
        );
  }

  @override
  Widget build(BuildContext context) {
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final slotMinutes =
        (_slotDurationDraft ?? settings.prayerSlotDurationMinutes.toDouble())
            .round();

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            FrostedSettingsSliverAppBar(
              title: l10n.settingsNotificationsTitle,
            ),
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SettingsSectionHeader(
                    title: l10n.notifSectionTitle,
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 8),
                  ),
                  SettingsGroupCard(
                    children: [
                      SettingsSwitchTile(
                        icon: Icons.notifications_active_rounded,
                        iconColor: const Color(0xFFFF3B30),
                        title: l10n.notifEnableTitle,
                        subtitle: _isNotificationsSupported
                            ? l10n.notifEnableSubSupported
                            : l10n.notifEnableSubUnsupported,
                        value: settings.notificationsEnabled,
                        onChanged: (value) =>
                            _onNotificationsToggled(settings, value),
                      ),
                      SettingsSwitchTile(
                        icon: Icons.task_alt_rounded,
                        iconColor: const Color(0xFF34C759),
                        title: l10n.notifPhasePromptsTitle,
                        subtitle: l10n.notifPhasePromptsSub,
                        value: settings.phasePromptsEnabled,
                        onChanged: (value) async {
                          await ref
                              .read(settingsProvider.notifier)
                              .updateSettings(
                                settings.copyWith(phasePromptsEnabled: value),
                              );
                        },
                      ),
                      if (_isAndroid) ...[
                        SettingsNavTile(
                          icon: Icons.alarm_on_rounded,
                          iconColor: const Color(0xFFFF9500),
                          title: l10n.notifExactAlarmTitle,
                          subtitle: l10n.notifExactAlarmSub,
                          trailingWidget: _exactAlarmGranted == null
                              ? null
                              : SettingsStatusPill(
                                  label: _exactAlarmGranted!
                                      ? l10n.notifGranted
                                      : l10n.notifNeedsEnable,
                                  color: _exactAlarmGranted!
                                      ? const Color(0xFF34C759)
                                      : const Color(0xFFFF9500),
                                ),
                          onTap: () async {
                            await openAppSettings();
                            await _refreshPermissions();
                          },
                        ),
                        SettingsNavTile(
                          icon: Icons.battery_saver_rounded,
                          iconColor: const Color(0xFF007AFF),
                          title: l10n.notifBatteryTitle,
                          subtitle: l10n.notifBatterySub,
                          trailingWidget: _batteryIgnored == null
                              ? null
                              : SettingsStatusPill(
                                  label: _batteryIgnored!
                                      ? l10n.notifEnabled
                                      : l10n.notifDisabled,
                                  color: _batteryIgnored!
                                      ? const Color(0xFF34C759)
                                      : const Color(0xFFFF9500),
                                ),
                          onTap: () async {
                            await AppPermissions
                                .requestIgnoreBatteryOptimizationsIfNeeded();
                            await _refreshPermissions();
                          },
                        ),
                      ],
                    ],
                  ),
                  SettingsSectionHeader(title: l10n.notifPrepHeader),
                  SettingsGroupCard(
                    children: [
                      SettingsSwitchTile(
                        icon: Icons.self_improvement_rounded,
                        iconColor: const Color(0xFF5856D6),
                        title: l10n.notifQuietModeTitle,
                        subtitle: l10n.notifQuietModeSub,
                        value: settings.focusModeEnabled,
                        onChanged: (value) async {
                          await ref
                              .read(settingsProvider.notifier)
                              .updateSettings(
                                settings.copyWith(focusModeEnabled: value),
                              );
                        },
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topCenter,
                        child: settings.focusModeEnabled
                            ? Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  12,
                                  16,
                                  16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          l10n.notifLeadLabel,
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        SettingsStatusPill(
                                          label: l10n.notifMinutesValue(
                                            settings.focusLeadMinutes,
                                          ),
                                          color: theme.colorScheme.primary,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: _leadOptions.map((mins) {
                                        final selected =
                                            settings.focusLeadMinutes == mins;
                                        return Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 3,
                                            ),
                                            child: GestureDetector(
                                              onTap: () async {
                                                if (selected) return;
                                                HapticFeedback.selectionClick();
                                                await ref
                                                    .read(settingsProvider
                                                        .notifier)
                                                    .updateSettings(
                                                      settings.copyWith(
                                                        focusLeadMinutes: mins,
                                                      ),
                                                    );
                                              },
                                              child: AnimatedContainer(
                                                duration: const Duration(
                                                  milliseconds: 200,
                                                ),
                                                curve: Curves.easeOutCubic,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  vertical: 9,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: selected
                                                      ? theme
                                                          .colorScheme.primary
                                                      : theme.colorScheme
                                                          .surfaceContainerHighest
                                                          .withValues(
                                                              alpha: 0.65),
                                                  borderRadius:
                                                      BorderRadius.circular(11),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    l10n.notifMinShort(mins),
                                                    style: theme
                                                        .textTheme.bodySmall
                                                        ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: selected
                                                          ? theme.colorScheme
                                                              .onPrimary
                                                          : theme.colorScheme
                                                              .onSurface,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                  SettingsSectionHeader(title: l10n.notifWindowHeader),
                  SettingsGroupCard(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                const SettingsIconBadge(
                                  icon: Icons.timelapse_rounded,
                                  color: Color(0xFF007AFF),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Text(
                                    l10n.notifSlotDurationTitle,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15.5,
                                    ),
                                  ),
                                ),
                                SettingsStatusPill(
                                  label: l10n.notifMinutesValue(slotMinutes),
                                  color: theme.colorScheme.primary,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                trackHeight: 4,
                                thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 9,
                                ),
                              ),
                              child: Slider(
                                value: slotMinutes.toDouble().clamp(10, 45),
                                min: 10,
                                max: 45,
                                divisions: 35,
                                label: l10n.notifMinutesValue(slotMinutes),
                                onChanged: (value) {
                                  setState(() => _slotDurationDraft = value);
                                },
                                onChangeEnd: (value) async {
                                  final rounded = value.round();
                                  setState(() => _slotDurationDraft = null);
                                  if (rounded ==
                                      settings.prayerSlotDurationMinutes) {
                                    return;
                                  }
                                  await ref
                                      .read(settingsProvider.notifier)
                                      .updateSettings(
                                        settings.copyWith(
                                          prayerSlotDurationMinutes: rounded,
                                        ),
                                      );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SettingsSectionFooter(text: l10n.notifSlotDurationFooter),
                  SettingsSectionHeader(title: l10n.notifReliabilityHeader),
                  SettingsGroupCard(
                    children: [
                      SettingsNavTile(
                        icon: Icons.battery_saver_rounded,
                        iconColor: const Color(0xFFFF9500),
                        title: l10n.notifBatteryExemptTitle,
                        subtitle: l10n.notifBatteryExemptSub,
                        onTap: () async {
                          if (kIsWeb ||
                              (!Platform.isAndroid && !Platform.isIOS)) {
                            appSnack(context, l10n.notifBatteryMobileOnly);
                            return;
                          }
                          try {
                            final opened = await openAppSettings();
                            if (!opened && context.mounted) {
                              appSnack(context, l10n.notifOpenSettingsFailed);
                            }
                          } catch (_) {
                            if (context.mounted) {
                              appSnack(
                                context,
                                l10n.notifOpenSettingsUnavailable,
                              );
                            }
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 36),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
