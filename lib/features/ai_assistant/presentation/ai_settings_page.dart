import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../settings/presentation/widgets/settings_ui_components.dart';
import '../application/ai_providers.dart';
import '../domain/ai_local_model_spec.dart';
import '../domain/ai_provider_config.dart';
import '../domain/ai_user_style_profile.dart';
import 'package:al_ribat/l10n/app_localizations.dart';
import 'widgets/ai_model_download_sheet.dart';

class AiSettingsPage extends ConsumerStatefulWidget {
  const AiSettingsPage({super.key});

  @override
  ConsumerState<AiSettingsPage> createState() => _AiSettingsPageState();
}

class _AiSettingsPageState extends ConsumerState<AiSettingsPage> {
  late final TextEditingController _keyController;
  bool _obscureKey = true;
  bool _savedFeedback = false;

  @override
  void initState() {
    super.initState();
    final config = ref.read(aiConfigProvider);
    _keyController = TextEditingController(text: config.groqApiKey ?? '');
  }

  @override
  void dispose() {
    _keyController.dispose();
    super.dispose();
  }

  Future<void> _saveApiKey() async {
    HapticFeedback.lightImpact();
    final config = ref.read(aiConfigProvider);
    await ref.read(aiConfigProvider.notifier).updateConfig(
          config.copyWith(
            type: AiProviderType.groqCloud,
            groqApiKey: _keyController.text.trim(),
            hasCompletedOnboarding: true,
          ),
        );
    if (!mounted) return;
    setState(() => _savedFeedback = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _savedFeedback = false);
    });
  }

  Future<void> _openGroqConsole() async {
    final uri = Uri.parse('https://console.groq.com/keys');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final config = ref.watch(aiConfigProvider);
    final isLocal = config.type == AiProviderType.localLlm;
    final engineAccent =
        isLocal ? const Color(0xFF00A86B) : const Color(0xFF007AFF);
    final perms = isLocal
        ? ref.watch(aiLocalPermissionsProvider)
        : ref.watch(aiCloudPermissionsProvider);
    Future<void> savePerms(dynamic next) {
      return isLocal
          ? ref
              .read(aiLocalPermissionsProvider.notifier)
              .updatePermissions(next)
          : ref
              .read(aiCloudPermissionsProvider.notifier)
              .updatePermissions(next);
    }

    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final activeEngineName =
        isLocal ? l10n.aiProviderLocalLabel : l10n.aiProviderCloudLabel;

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        slivers: [
          FrostedSettingsSliverAppBar(
            title: l10n.aiSettingsTitle,
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                // Active engine status card
                SettingsGroupCard(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          SettingsIconBadge(
                            icon: isLocal
                                ? Icons.smartphone_rounded
                                : Icons.cloud_rounded,
                            color: engineAccent,
                            size: 42,
                            iconSize: 22,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.aiActiveEngineLabel,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: colorScheme.onSurface
                                        .withValues(alpha: 0.56),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  activeEngineName,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SettingsStatusPill(
                            label: config.isConfigured
                                ? l10n.aiStatusReady
                                : l10n.aiStatusNeedsSetup,
                            color: config.isConfigured
                                ? const Color(0xFF34C759)
                                : const Color(0xFFFF9500),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // Single unified engine switcher (controls both setup & permissions)
                SettingsSectionHeader(title: l10n.aiProviderSectionTitle),
                SettingsGroupCard(
                  dividerIndent: 16,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: AnimatedSegmentedControl<AiProviderType>(
                        options: [
                          SegmentOption(
                            value: AiProviderType.groqCloud,
                            label: l10n.aiProviderCloudLabel,
                            icon: Icons.cloud_outlined,
                          ),
                          SegmentOption(
                            value: AiProviderType.localLlm,
                            label: l10n.aiProviderLocalLabel,
                            icon: Icons.smartphone_rounded,
                          ),
                        ],
                        selected: config.type,
                        onChanged: (next) async {
                          await ref
                              .read(aiConfigProvider.notifier)
                              .updateConfig(config.copyWith(type: next));
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                      child: _ProviderComparisonBox(type: config.type),
                    ),
                  ],
                ),

                // Engine-specific setup section (completely separated!)
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: config.type == AiProviderType.groqCloud
                      ? _buildGroqSection(l10n, theme, colorScheme, config)
                      : _buildLocalModelsPreview(
                          l10n,
                          theme,
                          colorScheme,
                          config,
                        ),
                ),

                // Engine-specific permissions (NO duplicate segmented control!)
                SettingsSectionHeader(
                  title: isLocal
                      ? '${l10n.aiPermissionsSectionTitle} — ${l10n.aiPermissionsLocalTab}'
                      : '${l10n.aiPermissionsSectionTitle} — ${l10n.aiPermissionsCloudTab}',
                ),
                SettingsGroupCard(
                  children: [
                    SettingsSwitchTile(
                      icon: Icons.task_alt_rounded,
                      iconColor: const Color(0xFF34C759),
                      title: l10n.aiPermActivitiesTitle,
                      subtitle: l10n.aiPermActivitiesSubtitle,
                      value: perms.allowActivities,
                      onChanged: (v) =>
                          savePerms(perms.copyWith(allowActivities: v)),
                    ),
                    SettingsSwitchTile(
                      icon: Icons.mosque_rounded,
                      iconColor: const Color(0xFF1F6F4A),
                      title: l10n.aiPermPrayerTitle,
                      subtitle: l10n.aiPermPrayerSubtitle,
                      value: perms.allowPrayer,
                      onChanged: (v) =>
                          savePerms(perms.copyWith(allowPrayer: v)),
                    ),
                    SettingsSwitchTile(
                      icon: Icons.folder_rounded,
                      iconColor: const Color(0xFFFF9500),
                      title: l10n.aiPermProjectsTitle,
                      subtitle: l10n.aiPermProjectsSubtitle,
                      value: perms.allowProjects,
                      onChanged: (v) =>
                          savePerms(perms.copyWith(allowProjects: v)),
                    ),
                    SettingsSwitchTile(
                      icon: Icons.timer_rounded,
                      iconColor: const Color(0xFF5856D6),
                      title: l10n.aiPermFocusTitle,
                      subtitle: l10n.aiPermFocusSubtitle,
                      value: perms.allowWorkSessions,
                      onChanged: (v) =>
                          savePerms(perms.copyWith(allowWorkSessions: v)),
                    ),
                    SettingsSwitchTile(
                      icon: Icons.menu_book_rounded,
                      iconColor: const Color(0xFFFF3B30),
                      title: l10n.aiPermReflectionsFullTitle,
                      subtitle: l10n.aiPermReflectionsFullSubtitle,
                      value: perms.allowReflections,
                      onChanged: (v) =>
                          savePerms(perms.copyWith(allowReflections: v)),
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      child: perms.allowReflections
                          ? const SizedBox.shrink()
                          : SettingsSwitchTile(
                              icon: Icons.shield_outlined,
                              iconColor: const Color(0xFF007AFF),
                              title: l10n.aiPermReflectionSummaryTitle,
                              subtitle: l10n.aiPermReflectionSummarySubtitle,
                              value: perms.allowReflectionSummary,
                              onChanged: (v) {
                                ref
                                    .read(aiReflectionSummaryApprovedProvider
                                        .notifier)
                                    .state = false;
                                savePerms(
                                    perms.copyWith(allowReflectionSummary: v));
                              },
                            ),
                    ),
                  ],
                ),
                SettingsSectionFooter(
                  text: l10n.aiPermissionsFooter,
                ),

                // Dedicated Global Assistant Settings section
                SettingsSectionHeader(title: l10n.aiGlobalSettingsHeader),
                SettingsGroupCard(
                  children: [
                    SettingsSwitchTile(
                      icon: Icons.notifications_active_outlined,
                      iconColor: const Color(0xFFFF9500),
                      title: l10n.aiPermProactiveAlertsTitle,
                      subtitle: l10n.aiPermProactiveAlertsSubtitle,
                      value: config.proactiveAlertsEnabled,
                      onChanged: (v) =>
                          ref.read(aiConfigProvider.notifier).updateConfig(
                                config.copyWith(proactiveAlertsEnabled: v),
                              ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          SettingsIconBadge(
                            icon: Icons.auto_awesome_rounded,
                            color: config.isConfigured
                                ? engineAccent
                                : const Color(0xFFFF9500),
                            size: 36,
                            iconSize: 19,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.aiSmartTriageStatusTitle,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  config.isConfigured
                                      ? l10n.aiSmartTriageStatusReady(
                                          activeEngineName,
                                        )
                                      : l10n.aiSmartTriageStatusOff,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurface
                                        .withValues(alpha: 0.62),
                                    height: 1.35,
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
                const SizedBox(height: 8),
                // Communication Style & Memory section
                SettingsSectionHeader(title: l10n.aiStyleSectionTitle),
                _AiStyleMemoryCard(accent: engineAccent),
                const SizedBox(height: 36),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroqSection(
    AppLocalizations l10n,
    ThemeData theme,
    ColorScheme colorScheme,
    AiProviderConfig config,
  ) {
    return Column(
      key: const ValueKey('groq_section'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSectionHeader(title: l10n.aiGroqSectionTitle),
        SettingsGroupCard(
          dividerIndent: 16,
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: TextField(
                      controller: _keyController,
                      obscureText: _obscureKey,
                      textDirection: TextDirection.ltr,
                      decoration: InputDecoration(
                        labelText: l10n.aiGroqApiKeyLabel,
                        hintText: 'gsk_...',
                        filled: false,
                        fillColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        prefixIcon: const Icon(Icons.key_rounded, size: 19),
                        suffixIcon: IconButton(
                          onPressed: () =>
                              setState(() => _obscureKey = !_obscureKey),
                          icon: Icon(
                            _obscureKey
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 19,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: PressableScale(
                          onTap: _openGroqConsole,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                              color:
                                  colorScheme.primary.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.open_in_new_rounded,
                                    size: 16, color: colorScheme.primary),
                                const SizedBox(width: 6),
                                Text(
                                  l10n.aiGetFreeKey,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: PressableScale(
                          onTap: _saveApiKey,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            decoration: BoxDecoration(
                              color: _savedFeedback
                                  ? const Color(0xFF34C759)
                                  : colorScheme.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  _savedFeedback
                                      ? Icons.check_rounded
                                      : Icons.save_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  _savedFeedback
                                      ? l10n.aiKeySaved
                                      : l10n.aiSaveKey,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    l10n.aiGroqStepsGuide,
                    style: theme.textTheme.bodySmall?.copyWith(
                      height: 1.5,
                      color: colorScheme.onSurface.withValues(alpha: 0.65),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.aiGroqModelLabel,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colorScheme.onSurface.withValues(alpha: 0.72),
                    ),
                  ),
                  const SizedBox(height: 8),
                  AnimatedSegmentedControl<String>(
                    options: [
                      SegmentOption(
                        value: AiProviderConfig.defaultGroqModel,
                        label: l10n.aiGroqModelBest,
                      ),
                      SegmentOption(
                        value: AiProviderConfig.fastGroqModel,
                        label: l10n.aiGroqModelFast,
                      ),
                    ],
                    selected: config.groqModel == AiProviderConfig.fastGroqModel
                        ? AiProviderConfig.fastGroqModel
                        : AiProviderConfig.defaultGroqModel,
                    onChanged: (m) => ref
                        .read(aiConfigProvider.notifier)
                        .updateConfig(config.copyWith(groqModel: m)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLocalModelsPreview(
    AppLocalizations l10n,
    ThemeData theme,
    ColorScheme colorScheme,
    AiProviderConfig config,
  ) {
    final downloaded =
        ref.watch(downloadedModelsProvider).valueOrNull ?? const {};
    final dlState = ref.watch(aiModelDownloadProvider);

    return Column(
      key: const ValueKey('local_section'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingsSectionHeader(title: l10n.aiLocalModelsSectionTitle),
        SettingsSectionFooter(text: l10n.aiLocalLowRamTip),
        const SizedBox(height: 6),
        SettingsGroupCard(
          dividerIndent: 16,
          children: [
            for (final spec in LocalModelSpec.catalog)
              Builder(
                builder: (_) {
                  final path = downloaded[spec.id];
                  final isDownloaded = path != null;
                  final isThisDownloading = dlState.isDownloading &&
                      dlState.activeSpec?.id == spec.id;
                  final dlPct = (dlState.progress.fraction * 100).round();
                  final isSelected = isDownloaded &&
                      config.localModelId == spec.id &&
                      config.type == AiProviderType.localLlm;
                  return Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SettingsIconBadge(
                              icon: Icons.memory_rounded,
                              color: Color(0xFF5856D6),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          spec.displayName,
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF5856D6)
                                              .withValues(alpha: 0.12),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: Text(
                                          spec.badge,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF5856D6),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    spec.description,
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: colorScheme.onSurface
                                          .withValues(alpha: 0.65),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.aiLocalModelSpecsLine(
                                      spec.sizeMb,
                                      (spec.requiredRamMb / 1000)
                                          .toStringAsFixed(1),
                                      spec.arabicQualityLabel,
                                      spec.speedNote,
                                    ),
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme.onSurface
                                          .withValues(alpha: 0.55),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: PressableScale(
                                onTap: () async {
                                  if (isDownloaded) {
                                    HapticFeedback.lightImpact();
                                    await ref
                                        .read(aiConfigProvider.notifier)
                                        .updateConfig(
                                          config.copyWith(
                                            type: AiProviderType.localLlm,
                                            localModelId: spec.id,
                                            localModelPath: path,
                                            hasCompletedOnboarding: true,
                                          ),
                                        );
                                  } else {
                                    await showModelDownloadSheet(context, spec);
                                  }
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 9),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFF34C759)
                                            .withValues(alpha: 0.14)
                                        : colorScheme.primary
                                            .withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Center(
                                    child: Text(
                                      isSelected
                                          ? l10n.aiLocalModelActive
                                          : isThisDownloading
                                              ? l10n.aiLocalModelDownloadingPct(
                                                  dlPct,
                                                )
                                              : (isDownloaded
                                                  ? l10n.aiLocalModelActivate
                                                  : l10n
                                                      .aiLocalModelDownloadSize(
                                                      spec.sizeMb,
                                                    )),
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                        color: isSelected
                                            ? const Color(0xFF34C759)
                                            : colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (isDownloaded) ...[
                              const SizedBox(width: 8),
                              PressableScale(
                                onTap: () async {
                                  HapticFeedback.selectionClick();
                                  await ref
                                      .read(modelDownloadManagerProvider)
                                      .deleteModel(spec);
                                  if (config.localModelId == spec.id) {
                                    await ref
                                        .read(aiConfigProvider.notifier)
                                        .updateConfig(
                                          config.copyWith(
                                            type: AiProviderType.groqCloud,
                                            clearLocalModel: true,
                                          ),
                                        );
                                  }
                                  ref.invalidate(downloadedModelsProvider);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 9,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFF3B30)
                                        .withValues(alpha: 0.11),
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Text(
                                    l10n.actionDelete,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFFF3B30),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ],
    );
  }
}

class _AiStyleMemoryCard extends ConsumerWidget {
  const _AiStyleMemoryCard({required this.accent});
  final Color accent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final style = ref.watch(aiUserStyleProvider);

    return SettingsGroupCard(
      dividerIndent: 16,
      children: [
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.aiToneLabel,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 8),
              AnimatedSegmentedControl<AiTonePreference>(
                options: [
                  SegmentOption(
                    value: AiTonePreference.gentle,
                    label: l10n.aiToneGentle,
                  ),
                  SegmentOption(
                    value: AiTonePreference.balanced,
                    label: l10n.aiToneBalanced,
                  ),
                  SegmentOption(
                    value: AiTonePreference.firm,
                    label: l10n.aiToneFirm,
                  ),
                  SegmentOption(
                    value: AiTonePreference.auto,
                    label: l10n.aiToneAuto,
                  ),
                ],
                selected: style.tonePreference,
                onChanged: (next) => ref
                    .read(aiUserStyleProvider.notifier)
                    .updateProfile(style.copyWith(tonePreference: next)),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.aiVerbosityLabel,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 8),
              AnimatedSegmentedControl<AiVerbosity>(
                options: [
                  SegmentOption(
                    value: AiVerbosity.concise,
                    label: l10n.aiVerbosityConcise,
                  ),
                  SegmentOption(
                    value: AiVerbosity.normal,
                    label: l10n.aiVerbosityNormal,
                  ),
                  SegmentOption(
                    value: AiVerbosity.detailed,
                    label: l10n.aiVerbosityDetailed,
                  ),
                ],
                selected: style.verbosity,
                onChanged: (next) => ref
                    .read(aiUserStyleProvider.notifier)
                    .updateProfile(style.copyWith(verbosity: next)),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.aiMemoryTitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
              const SizedBox(height: 8),
              if (style.learnedPreferences.isEmpty)
                Text(
                  l10n.aiMemoryEmpty,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurface.withValues(alpha: 0.56),
                    height: 1.4,
                  ),
                )
              else ...[
                for (var i = 0; i < style.learnedPreferences.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Container(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        12,
                        6,
                        4,
                        6,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              style.learnedPreferences[i],
                              style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            icon: Icon(
                              Icons.close_rounded,
                              size: 16,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.55),
                            ),
                            onPressed: () => ref
                                .read(aiUserStyleProvider.notifier)
                                .updateProfile(style.removePreferenceAt(i)),
                          ),
                        ],
                      ),
                    ),
                  ),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    onPressed: () {
                      ref.read(aiUserStyleProvider.notifier).reset();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.aiMemoryResetSnack)),
                      );
                    },
                    icon: const Icon(Icons.delete_sweep_outlined, size: 17),
                    label: Text(l10n.aiMemoryResetBtn),
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFFF3B30),
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ProviderComparisonBox extends StatelessWidget {
  const _ProviderComparisonBox({required this.type});

  final AiProviderType type;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isCloud = type == AiProviderType.groqCloud;
    final tint = isCloud ? const Color(0xFF007AFF) : const Color(0xFF5856D6);
    final lines = isCloud
        ? [
            l10n.aiCloudBullet1,
            l10n.aiCloudBullet2,
            l10n.aiCloudBullet3,
            l10n.aiCloudBullet4,
          ]
        : [
            l10n.aiLocalBullet1,
            l10n.aiLocalBullet2,
            l10n.aiLocalBullet3,
            l10n.aiLocalBullet4,
          ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final l in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 3),
              child: Text(
                l,
                style: theme.textTheme.bodySmall?.copyWith(height: 1.45),
              ),
            ),
        ],
      ),
    );
  }
}
