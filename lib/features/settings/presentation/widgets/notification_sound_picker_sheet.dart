import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:al_ribat/core/theme/app_design_tokens.dart';
import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import 'package:al_ribat/features/settings/domain/notification_preferences.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'package:al_ribat/services/notification_sound_platform.dart';

String notificationSoundLabel(
  AppLocalizations l10n,
  NotificationSoundOption option, {
  CustomNotificationSound? customSound,
}) {
  return switch (option) {
    NotificationSoundOption.calm => l10n.notifSoundCalm,
    NotificationSoundOption.chime => l10n.notifSoundChime,
    NotificationSoundOption.breeze => l10n.notifSoundBreeze,
    NotificationSoundOption.resonant => l10n.notifSoundResonant,
    NotificationSoundOption.system => l10n.notifSoundSystem,
    NotificationSoundOption.silent => l10n.notifSoundSilent,
    NotificationSoundOption.custom =>
      customSound?.displayName ?? l10n.notifSoundCustom,
  };
}

Future<({NotificationSoundOption option, CustomNotificationSound? custom})?>
    showNotificationSoundPickerSheet(
  BuildContext context, {
  required String title,
  required NotificationCategory category,
  required NotificationSoundOption currentOption,
  required CustomNotificationSound? currentCustom,
  required String channelName,
}) {
  return showModalBottomSheet<
      ({NotificationSoundOption option, CustomNotificationSound? custom})>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppDesignTokens.radiusSheet),
      ),
    ),
    builder: (ctx) => _NotificationSoundPickerSheet(
      title: title,
      category: category,
      currentOption: currentOption,
      currentCustom: currentCustom,
      channelName: channelName,
    ),
  );
}

class _NotificationSoundPickerSheet extends StatefulWidget {
  const _NotificationSoundPickerSheet({
    required this.title,
    required this.category,
    required this.currentOption,
    required this.currentCustom,
    required this.channelName,
  });

  final String title;
  final NotificationCategory category;
  final NotificationSoundOption currentOption;
  final CustomNotificationSound? currentCustom;
  final String channelName;

  @override
  State<_NotificationSoundPickerSheet> createState() =>
      _NotificationSoundPickerSheetState();
}

class _NotificationSoundPickerSheetState
    extends State<_NotificationSoundPickerSheet> {
  late NotificationSoundOption _selected;
  CustomNotificationSound? _custom;
  bool _importing = false;

  static const _builtInOptions = <NotificationSoundOption>[
    NotificationSoundOption.calm,
    NotificationSoundOption.chime,
    NotificationSoundOption.breeze,
    NotificationSoundOption.resonant,
    NotificationSoundOption.system,
    NotificationSoundOption.silent,
  ];

  @override
  void initState() {
    super.initState();
    _selected = widget.currentOption;
    _custom = widget.currentCustom;
  }

  @override
  void dispose() {
    NotificationSoundPlatform.stopPreview();
    super.dispose();
  }

  Future<void> _pickCustomFile() async {
    if (_importing) return;
    setState(() => _importing = true);
    try {
      final res = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['mp3', 'ogg', 'wav', 'm4a'],
      );
      if (res == null || res.files.single.path == null) return;
      final file = res.files.single;
      final nextVersion = (_custom?.channelVersion ?? 0) + 1;
      final newChannelId = buildNotificationChannelId(
        widget.category,
        NotificationSoundOption.custom,
        customVersion: nextVersion,
      );
      final oldChannelId = buildNotificationChannelId(
        widget.category,
        _selected,
        customVersion: _custom?.channelVersion ?? 1,
      );
      final savedUri =
          await NotificationSoundPlatform.importCustomSoundAndCreateChannel(
        sourcePath: file.path!,
        category: widget.category,
        displayName: file.name,
        channelId: newChannelId,
        channelName: widget.channelName,
        oldChannelId: oldChannelId,
        importance: widget.category == NotificationCategory.task ? 3 : 4,
      );
      if (!mounted) return;
      if (savedUri == null) {
        appSnack(context, AppLocalizations.of(context).notifSoundImportFailed);
        return;
      }
      final picked = CustomNotificationSound(
        uri: savedUri,
        displayName: file.name,
        channelVersion: nextVersion,
      );
      setState(() {
        _custom = picked;
        _selected = NotificationSoundOption.custom;
      });
      await NotificationSoundPlatform.preview(
        option: NotificationSoundOption.custom,
        customUri: savedUri,
      );
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final accent = theme.colorScheme.primary;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppSheetHeader(
              title: widget.title,
              icon: Icons.music_note_rounded,
              onClose: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: 8),
            InsetGroupedCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final opt in _builtInOptions)
                    _SoundRowTile(
                      label: notificationSoundLabel(l10n, opt),
                      selected: _selected == opt,
                      canPreview: opt != NotificationSoundOption.silent,
                      accent: accent,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _selected = opt);
                        NotificationSoundPlatform.preview(option: opt);
                      },
                      onPreview: () {
                        HapticFeedback.lightImpact();
                        NotificationSoundPlatform.preview(option: opt);
                      },
                    ),
                  if (_custom != null)
                    _SoundRowTile(
                      label: _custom!.displayName,
                      subtitle: l10n.notifSoundCustom,
                      selected: _selected == NotificationSoundOption.custom,
                      canPreview: true,
                      accent: accent,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(
                          () => _selected = NotificationSoundOption.custom,
                        );
                        NotificationSoundPlatform.preview(
                          option: NotificationSoundOption.custom,
                          customUri: _custom!.uri,
                        );
                      },
                      onPreview: () {
                        HapticFeedback.lightImpact();
                        NotificationSoundPlatform.preview(
                          option: NotificationSoundOption.custom,
                          customUri: _custom!.uri,
                        );
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SoftActionButton(
              icon: _importing
                  ? Icons.hourglass_top_rounded
                  : Icons.audio_file_rounded,
              label: l10n.notifSoundPickFile,
              color: accent,
              onTap: () {
                if (!_importing) _pickCustomFile();
              },
            ),
            const SizedBox(height: 10),
            FilledButton(
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop(
                  (option: _selected, custom: _custom),
                );
              },
              child: Text(l10n.actionSave),
            ),
          ],
        ),
      ),
    );
  }
}

class _SoundRowTile extends StatelessWidget {
  const _SoundRowTile({
    required this.label,
    required this.selected,
    required this.canPreview,
    required this.accent,
    required this.onTap,
    required this.onPreview,
    this.subtitle,
  });

  final String label;
  final String? subtitle;
  final bool selected;
  final bool canPreview;
  final Color accent;
  final VoidCallback onTap;
  final VoidCallback onPreview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: [
            CircularCheckToggle(
              checked: selected,
              color: accent,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            if (canPreview)
              IconButton(
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.play_circle_fill_rounded,
                  color: selected
                      ? accent
                      : theme.colorScheme.onSurfaceVariant.withValues(
                          alpha: 0.7,
                        ),
                ),
                onPressed: onPreview,
              ),
          ],
        ),
      ),
    );
  }
}
