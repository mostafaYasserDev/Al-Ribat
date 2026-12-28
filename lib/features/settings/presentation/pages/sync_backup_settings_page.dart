import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../application/providers.dart';
import '../../../../core/app_startup.dart';
import '../../../../core/security/app_security.dart';
import '../../../../core/ui_confirm.dart';
import '../../../../core/ui_feedback.dart';
import 'package:al_ribat/features/ai_assistant/application/ai_providers.dart';
import 'package:al_ribat/features/brain_dump/application/brain_dump_provider.dart';
import 'package:al_ribat/features/focus/application/active_focus_notifier.dart';
import 'package:al_ribat/features/settings/domain/app_settings.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import '../../../../services/backup/local_auto_backup_service.dart';
import '../../../../services/backup_export_service.dart';
import '../../../../services/calendar/google_calendar_sync_service.dart';
import '../../../../services/calendar/ics_export_service.dart';
import '../../../../services/cloud_sync_service.dart';
import '../../../../services/focus_foreground_service.dart';
import '../../../../services/google/google_drive_backup_service.dart';
import '../widgets/settings_action_sheet.dart';
import '../widgets/settings_ui_components.dart';

class SyncBackupSettingsPage extends ConsumerStatefulWidget {
  const SyncBackupSettingsPage({super.key});

  @override
  ConsumerState<SyncBackupSettingsPage> createState() =>
      _SyncBackupSettingsPageState();
}

class _SyncBackupSettingsPageState
    extends ConsumerState<SyncBackupSettingsPage> {
  bool _busy = false;
  DriveBackupMetadata? _driveMeta;
  bool _driveMetaLoaded = false;
  bool _gcalAutoSync = false;
  final _importTileKey = GlobalKey();
  final _icsTileKey = GlobalKey();
  final _locationBtnKey = GlobalKey();
  final _cloudRestoreBtnKey = GlobalKey();
  final _resetTileKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _gcalAutoSync = GoogleCalendarSyncService.isAutoSyncEnabled;
    if (CloudSyncService.currentUser != null) {
      _refreshDriveMeta();
    }
  }

  Future<void> _refreshDriveMeta() async {
    try {
      final meta = await GoogleDriveBackupService.findLatestBackup();
      if (mounted) {
        setState(() {
          _driveMeta = meta;
          _driveMetaLoaded = true;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _driveMetaLoaded = true);
    }
  }

  String _formatBytes(int? bytes) {
    if (bytes == null || bytes <= 0) return '';
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
  }

  Future<void> _run(Future<void> Function() action, String successMsg) async {
    setState(() => _busy = true);
    try {
      await action();
      if (mounted) appSnack(context, successMsg);
    } catch (e) {
      if (mounted) appError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _invalidateAll() {
    ref.invalidate(settingsProvider);
    ref.invalidate(activitiesProvider);
    ref.invalidate(workSessionsProvider);
    ref.invalidate(reflectionsProvider);
    ref.invalidate(todayPrayerScheduleProvider);
    ref.invalidate(prayerScheduleProvider);
    ref.invalidate(streakProvider);
    ref.invalidate(brainDumpProvider);
    ref.invalidate(projectsMetadataRevisionProvider);
    ref.invalidate(aiConfigProvider);
    ref.invalidate(aiCloudPermissionsProvider);
    ref.invalidate(aiLocalPermissionsProvider);
    ref.invalidate(aiSessionsProvider);
    ref.invalidate(aiActiveSessionIdProvider);
    ref.invalidate(aiChatProvider);
    ref.invalidate(aiUserStyleProvider);
    ref.invalidate(downloadedModelsProvider);
    ref.invalidate(aiReflectionSummaryApprovedProvider);
  }

  Future<BackupRestoreMode?> _askRestoreMode({
    required GlobalKey anchorKey,
    required String title,
    String? subtitle,
  }) {
    final l10n = AppLocalizations.of(context);
    return showAnchoredSettingsMenu<BackupRestoreMode>(
      context: context,
      anchorKey: anchorKey,
      title: title,
      subtitle: subtitle ?? l10n.syncRestoreModeSub,
      options: [
        AnchoredMenuOption(
          value: BackupRestoreMode.merge,
          title: l10n.syncMergeTitle,
          subtitle: l10n.syncMergeSub,
          icon: Icons.merge_rounded,
          color: const Color(0xFF007AFF),
        ),
        AnchoredMenuOption(
          value: BackupRestoreMode.replace,
          title: l10n.syncReplaceTitle,
          subtitle: l10n.syncReplaceSub,
          icon: Icons.delete_sweep_rounded,
          isDestructive: true,
        ),
      ],
    );
  }

  Future<void> _signInWithGoogle() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final cred = await CloudSyncService.signInWithGoogle();
      if (cred != null && mounted) {
        appSnack(context, l10n.syncSignInOk);
        _refreshDriveMeta();
      }
    } catch (e) {
      if (mounted) appError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmAndCloudRestore() async {
    final l10n = AppLocalizations.of(context);
    final mode = await _askRestoreMode(
      anchorKey: _cloudRestoreBtnKey,
      title: l10n.syncCloudRestoreTitle,
    );
    if (mode == null || !mounted) return;
    await _run(() async {
      await CloudSyncService.downloadBackup(mode: mode);
      _invalidateAll();
    },
        mode == BackupRestoreMode.merge
            ? l10n.syncCloudMergedOk
            : l10n.syncCloudRestoredOk);
  }

  Future<void> _syncGoogleCalendar(AppSettings settings) async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final schedule = await ref.read(todayPrayerScheduleProvider.future);
      final activities = await ref.read(activityRepositoryProvider).loadAll();
      final res = await GoogleCalendarSyncService.syncTodaySchedule(
        schedule: schedule,
        activities: activities,
        settings: settings,
      );
      if (mounted) {
        appSnack(context, l10n.syncGcalOk(res.syncedEvents));
      }
    } catch (e) {
      if (mounted) {
        appError(context, e, fallback: l10n.syncGcalErr);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _exportIcsSchedule(AppSettings settings) async {
    final l10n = AppLocalizations.of(context);
    final days = await showAnchoredSettingsMenu<int>(
      context: context,
      anchorKey: _icsTileKey,
      title: l10n.syncIcsRangeTitle,
      options: [
        AnchoredMenuOption(
          value: 1,
          title: l10n.syncIcsRangeToday,
          icon: Icons.today_rounded,
          color: const Color(0xFF007AFF),
        ),
        AnchoredMenuOption(
          value: 7,
          title: l10n.syncIcsRangeWeek,
          icon: Icons.date_range_rounded,
          color: const Color(0xFF5856D6),
        ),
        AnchoredMenuOption(
          value: 30,
          title: l10n.syncIcsRangeMonth,
          icon: Icons.calendar_month_rounded,
          color: const Color(0xFF34C759),
        ),
      ],
    );
    if (days == null || !mounted) return;
    setState(() => _busy = true);
    try {
      final schedule = await ref.read(todayPrayerScheduleProvider.future);
      final activities = await ref.read(activityRepositoryProvider).loadAll();
      final exported = await IcsExportService.exportInteractive(
        schedule: schedule,
        activities: activities,
        settings: settings,
        days: days,
      );
      if (exported && mounted) {
        appSnack(context, l10n.syncIcsOk);
      }
    } catch (e) {
      if (mounted) {
        appError(context, e, fallback: l10n.syncIcsErr);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _confirmAndImport() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    String? raw;
    BackupSummary? summary;
    try {
      raw = await BackupExportService.pickBackupJson();
      if (raw == null || !mounted) return;
      summary = BackupExportService.inspectJsonString(raw);
    } catch (e) {
      if (mounted) {
        appError(context, e, fallback: l10n.syncImportErr);
      }
      return;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
    if (!mounted) return;
    final previewText = l10n.syncImportPreviewSubtitle(
      summary.activitiesCount,
      summary.projectsCount,
      summary.reflectionsCount,
    );
    final mode = await _askRestoreMode(
      anchorKey: _importTileKey,
      title: l10n.syncImportTitle,
      subtitle: '$previewText\n${l10n.syncRestoreModeSub}',
    );
    if (mode == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await BackupExportService.restoreFromJsonString(raw, mode: mode);
      _invalidateAll();
      if (mounted) {
        appSnack(
          context,
          mode == BackupRestoreMode.merge
              ? l10n.syncImportMergedOk
              : l10n.syncImportReplacedOk,
        );
      }
    } catch (e) {
      if (mounted) {
        appError(context, e, fallback: l10n.syncImportErr);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _shareAutoBackup() async {
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      final shared = await LocalAutoBackupService.shareAutoBackupFile();
      if (shared && mounted) {
        final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
        appSnack(
          context,
          isMobile ? l10n.syncShareMobileOk : l10n.syncShareDesktopOk,
        );
      }
    } catch (e) {
      if (mounted) {
        appError(context, e, fallback: l10n.syncShareErr);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _showLocationMenu(
    AppSettings settings,
    String? currentPath,
  ) async {
    final l10n = AppLocalizations.of(context);
    final isDesktop =
        !kIsWeb && (Platform.isLinux || Platform.isWindows || Platform.isMacOS);
    final action = await showAnchoredSettingsMenu<String>(
      context: context,
      anchorKey: _locationBtnKey,
      title: l10n.syncLocationMenuTitle,
      options: [
        AnchoredMenuOption(
          value: 'change',
          title: l10n.syncLocationChangeTitle,
          subtitle: l10n.syncLocationChangeSub,
          icon: Icons.drive_file_move_rounded,
          color: const Color(0xFFFF9500),
        ),
        if (isDesktop)
          AnchoredMenuOption(
            value: 'open',
            title: l10n.syncLocationOpenTitle,
            subtitle: l10n.syncLocationOpenSub,
            icon: Icons.folder_open_rounded,
            color: const Color(0xFF007AFF),
          ),
        if (settings.autoLocalBackupPath != null)
          AnchoredMenuOption(
            value: 'reset',
            title: l10n.syncLocationResetTitle,
            subtitle: l10n.syncLocationResetSub,
            icon: Icons.settings_backup_restore_rounded,
            color: const Color(0xFF5856D6),
          ),
      ],
    );
    if (action == null || !mounted) return;

    if (action == 'open') {
      await _run(
        () => LocalAutoBackupService.openContainingFolder(),
        l10n.syncFolderOpenedOk,
      );
    } else if (action == 'reset') {
      await _run(() async {
        await ref.read(settingsProvider.notifier).updateSettings(
              settings.copyWith(
                autoLocalBackupEnabled: true,
                clearAutoLocalBackupPath: true,
              ),
            );
      }, l10n.syncPathResetOk);
    } else if (action == 'change') {
      await _pickAutoBackupLocation(settings, currentPath);
    }
  }

  Future<void> _pickAutoBackupLocation(
    AppSettings settings,
    String? currentPath,
  ) async {
    final l10n = AppLocalizations.of(context);
    try {
      String? initialDir;
      if (currentPath != null) {
        final parent = File(currentPath).parent;
        if (await parent.exists()) {
          initialDir = parent.path;
        }
      }

      String? chosenPath;
      final isDesktop = !kIsWeb &&
          (Platform.isLinux || Platform.isWindows || Platform.isMacOS);
      if (isDesktop) {
        chosenPath = await FilePicker.platform.saveFile(
          dialogTitle: l10n.syncPickFileTitle,
          fileName: currentPath != null
              ? File(currentPath).uri.pathSegments.last
              : LocalAutoBackupService.fileName,
          initialDirectory: initialDir,
          type: FileType.custom,
          allowedExtensions: const ['json'],
        );
        if (chosenPath != null && !chosenPath.toLowerCase().endsWith('.json')) {
          chosenPath = '$chosenPath.json';
        }
      } else {
        chosenPath = await FilePicker.platform.getDirectoryPath(
          dialogTitle: l10n.syncPickFolderTitle,
          initialDirectory: initialDir,
        );
      }

      if (chosenPath == null || chosenPath.trim().isEmpty || !mounted) return;
      await ref.read(settingsProvider.notifier).updateSettings(
            settings.copyWith(
              autoLocalBackupEnabled: true,
              autoLocalBackupPath: chosenPath.trim(),
            ),
          );
      if (mounted) {
        appSnack(context, l10n.syncPathChangedOk);
      }
    } catch (e) {
      if (mounted) {
        appError(context, e, fallback: l10n.syncPathChangeErr);
      }
    }
  }

  Future<void> _confirmAndResetSettings() async {
    final l10n = AppLocalizations.of(context);
    final choice = await showAnchoredSettingsMenu<String>(
      context: context,
      anchorKey: _resetTileKey,
      title: l10n.syncResetMenuTitle,
      subtitle: l10n.syncResetMenuSub,
      options: [
        AnchoredMenuOption(
          value: 'settings_only',
          title: l10n.syncResetSettingsOnlyTitle,
          subtitle: l10n.syncResetSettingsOnlySub,
          icon: Icons.tune_rounded,
        ),
        AnchoredMenuOption(
          value: 'data_only',
          title: l10n.syncResetDataOnlyTitle,
          subtitle: l10n.syncResetDataOnlySub,
          icon: Icons.cleaning_services_outlined,
          isDestructive: true,
        ),
        AnchoredMenuOption(
          value: 'factory_all',
          title: l10n.syncResetFactoryTitle,
          subtitle: l10n.syncResetFactorySub,
          icon: Icons.delete_forever_rounded,
          isDestructive: true,
        ),
      ],
    );
    if (choice == null || !mounted) return;

    if (choice == 'settings_only') {
      await _run(() async {
        await ref
            .read(settingsProvider.notifier)
            .updateSettings(AppSettings.defaults);
        ref.invalidate(todayPrayerScheduleProvider);
        ref.invalidate(prayerScheduleProvider);
      }, l10n.syncResetSettingsDone);
      return;
    }

    final isFactory = choice == 'factory_all';
    final confirmed = await confirmDestructiveAction(
      context,
      title: isFactory
          ? l10n.syncResetFactoryConfirmTitle
          : l10n.syncResetDataConfirmTitle,
      message: isFactory
          ? l10n.syncResetFactoryConfirmMsg
          : l10n.syncResetDataConfirmMsg,
      confirmLabel: isFactory
          ? l10n.syncResetFactoryConfirmBtn
          : l10n.syncResetDataConfirmBtn,
    );
    if (!confirmed || !mounted) return;

    await _run(() async {
      await ref.read(activeFocusProvider.notifier).cancelSession();
      if (FocusForegroundService.isAndroidForegroundSupported) {
        await FocusForegroundService.cancelCompletely();
      }
      await Hive.box<String>('activities_box').clear();
      await Hive.box<String>('reflections_box').clear();
      await Hive.box<String>('work_sessions_box').clear();

      final meta = Hive.box<String>('meta_box');
      if (isFactory) {
        await meta.clear();
        if (Hive.isBoxOpen('ai_secrets_box')) {
          await Hive.box<String>('ai_secrets_box').clear();
        }
        try {
          await ref.read(localLlmClientProvider).dispose();
          final baseDir = await getApplicationSupportDirectory();
          final modelsDir = Directory('${baseDir.path}/ai_models');
          if (await modelsDir.exists()) {
            await modelsDir.delete(recursive: true);
          }
        } catch (_) {}
        await AppSecurity.removePin();
        final sp = await SharedPreferences.getInstance();
        await sp.clear();
        await ref
            .read(settingsProvider.notifier)
            .updateSettings(AppSettings.defaults);
      } else {
        final keysToDelete = meta.keys.whereType<String>().where((k) {
          return k == 'brain_dump_v1' ||
              k == 'prayer_checkins_v1' ||
              k == 'streak_count' ||
              k == 'streak_last_date' ||
              k.startsWith('proj_groups_meta_') ||
              k.startsWith('proj_info_') ||
              k.startsWith('ai_chat_') ||
              k == 'ai_active_session_id_v1' ||
              k == 'ai_user_style_profile_v1' ||
              k == 'ai_dismissed_alerts_v1' ||
              k == GoogleCalendarSyncService.syncMapKey ||
              k == GoogleCalendarSyncService.calendarIdKey ||
              k == GoogleCalendarSyncService.lastSyncAtKey ||
              k == GoogleCalendarSyncService.autoSyncEnabledKey;
        }).toList();
        await meta.deleteAll(keysToDelete);
        if (mounted) setState(() => _gcalAutoSync = false);
      }
      _invalidateAll();
    }, isFactory ? l10n.syncResetFactoryDone : l10n.syncResetDataDone);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final settings =
        ref.watch(settingsProvider).valueOrNull ?? AppSettings.defaults;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        body: CustomScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          slivers: [
            FrostedSettingsSliverAppBar(
              title: l10n.settingsSyncTitle,
            ),
            SliverToBoxAdapter(
              child: StreamBuilder<User?>(
                initialData: CloudSyncService.currentUser,
                stream: CloudSyncService.authStateChanges,
                builder: (context, snapshot) {
                  final user = snapshot.data;
                  final signedIn = user != null;
                  final localeCode =
                      Localizations.localeOf(context).languageCode;
                  final driveMetaText = !signedIn || !_driveMetaLoaded
                      ? null
                      : (_driveMeta == null
                          ? l10n.syncDriveNoBackupYet
                          : l10n.syncDriveMeta(
                              _driveMeta!.modifiedTime == null
                                  ? l10n.syncNeverSaved
                                  : DateFormat('yyyy/MM/dd – HH:mm', localeCode)
                                      .format(
                                          _driveMeta!.modifiedTime!.toLocal()),
                              _formatBytes(_driveMeta!.sizeBytes),
                            ));
                  final lastGcalSync = GoogleCalendarSyncService.lastSyncedAt;
                  final gcalSubtitle = !signedIn
                      ? l10n.syncGcalTileSubSignedOut
                      : (lastGcalSync == null
                          ? l10n.syncGcalTileSubSignedIn
                          : l10n.syncGcalLastSync(
                              DateFormat('yyyy/MM/dd – HH:mm', localeCode)
                                  .format(lastGcalSync.toLocal()),
                            ));

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SettingsSectionHeader(
                        title: l10n.syncCloudHeader,
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          20,
                          12,
                          20,
                          8,
                        ),
                      ),
                      SettingsGroupCard(
                        dividerIndent: 16,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    SettingsIconBadge(
                                      icon: signedIn
                                          ? Icons.cloud_done_rounded
                                          : Icons.cloud_outlined,
                                      color: signedIn
                                          ? const Color(0xFF34C759)
                                          : const Color(0xFF007AFF),
                                      size: 40,
                                      iconSize: 22,
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            signedIn
                                                ? (user.displayName ??
                                                    l10n.syncGoogleAccountFallback)
                                                : l10n.syncNotConnected,
                                            style: theme.textTheme.titleSmall
                                                ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            signedIn
                                                ? (user.email ??
                                                    l10n.syncAvailable)
                                                : l10n.syncSignInPrompt,
                                            style: theme.textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                if (!AppStartup.isFirebaseReady) ...[
                                  const SizedBox(height: 12),
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.error
                                          .withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      l10n.syncUnavailableDevice,
                                      style:
                                          theme.textTheme.bodySmall?.copyWith(
                                        color: theme.colorScheme.error,
                                      ),
                                    ),
                                  ),
                                ],
                                if (driveMetaText != null) ...[
                                  const SizedBox(height: 10),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: theme
                                          .colorScheme.surfaceContainerHighest
                                          .withValues(alpha: 0.5),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          _driveMeta == null
                                              ? Icons.info_outline_rounded
                                              : Icons.history_rounded,
                                          size: 15,
                                          color: theme.colorScheme.onSurface
                                              .withValues(alpha: 0.65),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            driveMetaText,
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                              fontSize: 11.5,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                                if (_busy) ...[
                                  const SizedBox(height: 12),
                                  const ClipRRect(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(4)),
                                    child: LinearProgressIndicator(),
                                  ),
                                ],
                                const SizedBox(height: 14),
                                if (!signedIn)
                                  FilledButton.icon(
                                    onPressed:
                                        _busy || !AppStartup.isFirebaseReady
                                            ? null
                                            : _signInWithGoogle,
                                    icon: const Icon(Icons.login_rounded),
                                    label: Text(l10n.syncSignInBtn),
                                    style: FilledButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  )
                                else ...[
                                  Row(
                                    children: [
                                      Expanded(
                                        child: FilledButton.icon(
                                          onPressed: _busy
                                              ? null
                                              : () => _run(() async {
                                                    await CloudSyncService
                                                        .uploadBackup();
                                                    await _refreshDriveMeta();
                                                  }, l10n.syncUploadedOk),
                                          icon: const Icon(
                                            Icons.cloud_upload_outlined,
                                            size: 18,
                                          ),
                                          label: Text(l10n.syncUploadDriveBtn),
                                          style: FilledButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 11),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: KeyedSubtree(
                                          key: _cloudRestoreBtnKey,
                                          child: OutlinedButton.icon(
                                            onPressed: _busy
                                                ? null
                                                : _confirmAndCloudRestore,
                                            icon: const Icon(
                                              Icons.cloud_download_outlined,
                                              size: 18,
                                            ),
                                            label: Text(l10n.syncRestoreBtn),
                                            style: OutlinedButton.styleFrom(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 11),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  TextButton.icon(
                                    onPressed: _busy
                                        ? null
                                        : () => _run(() async {
                                              await CloudSyncService.signOut();
                                            }, l10n.syncSignedOutOk),
                                    icon: const Icon(Icons.logout_rounded,
                                        size: 18),
                                    label: Text(l10n.syncSignOutBtn),
                                    style: TextButton.styleFrom(
                                      foregroundColor: theme.colorScheme.error,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                      SettingsSectionHeader(title: l10n.syncCalendarHeader),
                      SettingsGroupCard(
                        children: [
                          SettingsSwitchTile(
                            icon: Icons.sync_rounded,
                            iconColor: const Color(0xFF34C759),
                            title: l10n.syncGcalAutoSwitchTitle,
                            subtitle: gcalSubtitle,
                            value: _gcalAutoSync && signedIn,
                            onChanged: _busy
                                ? (_) {}
                                : (value) async {
                                    if (!signedIn) {
                                      appSnack(
                                          context, l10n.syncGcalSignInFirst);
                                      return;
                                    }
                                    await GoogleCalendarSyncService
                                        .setAutoSyncEnabled(value);
                                    if (mounted) {
                                      setState(() => _gcalAutoSync = value);
                                    }
                                    if (value && mounted) {
                                      await _syncGoogleCalendar(settings);
                                    }
                                  },
                          ),
                          SettingsNavTile(
                            icon: Icons.event_available_rounded,
                            iconColor: const Color(0xFF007AFF),
                            title: l10n.syncGcalTileTitle,
                            subtitle: gcalSubtitle,
                            onTap: _busy
                                ? null
                                : () {
                                    if (!signedIn) {
                                      appSnack(
                                          context, l10n.syncGcalSignInFirst);
                                      return;
                                    }
                                    _syncGoogleCalendar(settings);
                                  },
                          ),
                          KeyedSubtree(
                            key: _icsTileKey,
                            child: SettingsNavTile(
                              icon: Icons.calendar_month_rounded,
                              iconColor: const Color(0xFF5856D6),
                              title: l10n.syncIcsTileTitle,
                              subtitle: l10n.syncIcsTileSub,
                              onTap: _busy
                                  ? null
                                  : () => _exportIcsSchedule(settings),
                            ),
                          ),
                        ],
                      ),
                      SettingsSectionHeader(title: l10n.syncLocalHeader),
                      SettingsGroupCard(
                        children: [
                          SettingsNavTile(
                            icon: Icons.save_alt_rounded,
                            iconColor: const Color(0xFF34C759),
                            title: l10n.syncExportTitle,
                            subtitle: l10n.syncExportSub,
                            onTap: _busy
                                ? null
                                : () async {
                                    HapticFeedback.lightImpact();
                                    setState(() => _busy = true);
                                    try {
                                      final exported = await BackupExportService
                                          .exportInteractive();
                                      if (exported && context.mounted) {
                                        appSnack(context, l10n.syncExportOk);
                                      }
                                    } catch (e) {
                                      if (context.mounted) {
                                        appError(
                                          context,
                                          e,
                                          fallback: l10n.syncExportErr,
                                        );
                                      }
                                    } finally {
                                      if (mounted) {
                                        setState(() => _busy = false);
                                      }
                                    }
                                  },
                          ),
                          KeyedSubtree(
                            key: _importTileKey,
                            child: SettingsNavTile(
                              icon: Icons.file_upload_outlined,
                              iconColor: const Color(0xFFFF9500),
                              title: l10n.syncImportTitle,
                              subtitle: l10n.syncImportSub,
                              onTap: _busy ? null : _confirmAndImport,
                            ),
                          ),
                        ],
                      ),
                      SettingsSectionHeader(title: l10n.syncAutoHeader),
                      _buildAutoLocalBackupCard(theme, l10n, settings),
                      SettingsSectionFooter(text: l10n.syncAutoFooter),
                      SettingsSectionHeader(title: l10n.syncManageHeader),
                      SettingsGroupCard(
                        children: [
                          KeyedSubtree(
                            key: _resetTileKey,
                            child: SettingsNavTile(
                              icon: Icons.restart_alt_rounded,
                              iconColor: const Color(0xFFFF3B30),
                              title: l10n.syncResetTileTitle,
                              subtitle: l10n.syncResetTileSub,
                              onTap: _busy ? null : _confirmAndResetSettings,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 36),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAutoLocalBackupCard(
    ThemeData theme,
    AppLocalizations l10n,
    AppSettings settings,
  ) {
    final isDark = theme.brightness == Brightness.dark;
    final localeCode = Localizations.localeOf(context).languageCode;
    return ValueListenableBuilder<LocalAutoBackupState>(
      valueListenable: LocalAutoBackupService.statusNotifier,
      builder: (context, status, _) {
        final lastSavedText = status.lastSavedAt == null
            ? l10n.syncNeverSaved
            : DateFormat('yyyy/MM/dd – HH:mm:ss', localeCode)
                .format(status.lastSavedAt!.toLocal());
        final expanded =
            settings.autoLocalBackupEnabled || status.filePath != null;

        return SettingsGroupCard(
          dividerIndent: 16,
          children: [
            SettingsSwitchTile(
              icon: Icons.autorenew_rounded,
              iconColor: const Color(0xFF34C759),
              title: l10n.syncAutoSwitchTitle,
              subtitle: l10n.syncAutoSwitchSub,
              value: settings.autoLocalBackupEnabled,
              onChanged: _busy
                  ? (_) {}
                  : (value) async {
                      await ref.read(settingsProvider.notifier).updateSettings(
                            settings.copyWith(autoLocalBackupEnabled: value),
                          );
                    },
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: expanded
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? Colors.white.withValues(alpha: 0.04)
                                  : theme.colorScheme.surfaceContainerHighest
                                      .withValues(alpha: 0.45),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      status.isWriting
                                          ? Icons.sync_rounded
                                          : Icons.check_circle_rounded,
                                      size: 16,
                                      color: settings.autoLocalBackupEnabled
                                          ? const Color(0xFF34C759)
                                          : theme.colorScheme.onSurface
                                              .withValues(alpha: 0.45),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        status.isWriting
                                            ? l10n.reflectionEditorSaving
                                            : l10n.syncLastUpdated(
                                                lastSavedText,
                                              ),
                                        style:
                                            theme.textTheme.bodySmall?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    SettingsStatusPill(
                                      label: settings.autoLocalBackupEnabled
                                          ? l10n.syncStatusActive
                                          : l10n.syncStatusStopped,
                                      color: settings.autoLocalBackupEnabled
                                          ? const Color(0xFF34C759)
                                          : theme.colorScheme.onSurface
                                              .withValues(alpha: 0.45),
                                    ),
                                  ],
                                ),
                                if (status.filePath != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    status.filePath!,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    textDirection: TextDirection.ltr,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontSize: 11,
                                      color: theme.colorScheme.onSurface
                                          .withValues(alpha: 0.56),
                                    ),
                                  ),
                                ],
                                if (status.lastError != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    l10n.syncSaveErrorPrefix(
                                      status.lastError!,
                                    ),
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: theme.colorScheme.error,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _TelegramQuickAction(
                                  icon: Icons.save_rounded,
                                  label: l10n.syncSaveNowBtn,
                                  color: const Color(0xFF34C759),
                                  enabled: !_busy,
                                  onTap: () => _run(
                                    () => LocalAutoBackupService.writeNow(),
                                    l10n.syncSavedNowOk,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _TelegramQuickAction(
                                  icon: Icons.ios_share_rounded,
                                  label: l10n.syncShareBtn,
                                  color: const Color(0xFF007AFF),
                                  enabled: !_busy,
                                  onTap: _shareAutoBackup,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: KeyedSubtree(
                                  key: _locationBtnKey,
                                  child: _TelegramQuickAction(
                                    icon: Icons.folder_rounded,
                                    label: l10n.syncFileLocationBtn,
                                    color: const Color(0xFFFF9500),
                                    enabled: !_busy,
                                    onTap: () => _showLocationMenu(
                                      settings,
                                      status.filePath,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        );
      },
    );
  }
}

class _TelegramQuickAction extends StatelessWidget {
  const _TelegramQuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final bg =
        isDark ? color.withValues(alpha: 0.14) : color.withValues(alpha: 0.10);

    return PressableScale(
      enabled: enabled,
      onTap: onTap,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled
              ? () {
                  HapticFeedback.lightImpact();
                  onTap();
                }
              : null,
          splashColor: color.withValues(alpha: 0.14),
          highlightColor: color.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: color, size: 20),
                const SizedBox(height: 5),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: color,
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
