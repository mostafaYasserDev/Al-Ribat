import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:al_ribat/core/ui/design_system.dart';
import 'package:al_ribat/core/ui_feedback.dart';
import '../../focus/presentation/focus_sessions_screen.dart';
import '../../projects/presentation/project_details_screen.dart';
import '../../projects/presentation/widgets/anchored_popover.dart';
import '../../reflections/presentation/widgets/apple_morph_route.dart';
import '../../settings/presentation/widgets/settings_ui_components.dart';
import '../application/ai_providers.dart';
import '../domain/ai_local_model_spec.dart';
import '../domain/ai_message.dart';
import '../domain/ai_provider_config.dart';
import '../domain/ai_tool_call.dart';
import 'ai_settings_page.dart';
import 'widgets/ai_aurora_background.dart';
import 'widgets/ai_setup_and_review.dart';

import 'package:al_ribat/l10n/app_localizations.dart';
import 'widgets/ai_chat_bubble.dart';

class AiChatScreen extends ConsumerStatefulWidget {
  const AiChatScreen({super.key, this.initialPrompt});

  final String? initialPrompt;

  static Future<void> open(
    BuildContext context, {
    BuildContext? sourceContext,
    Color? sourceColor,
    double sourceRadius = 12,
    String? initialPrompt,
  }) {
    final sourceRect = captureWidgetRect(sourceContext);
    return Navigator.of(context).push<void>(
      AppleMorphRoute<void>(
        sourceRect: sourceRect,
        sourceColor: sourceColor,
        sourceRadius: sourceRadius,
        builder: (_) => AiChatScreen(initialPrompt: initialPrompt),
      ),
    );
  }

  @override
  ConsumerState<AiChatScreen> createState() => _AiChatScreenState();
}

class _AiChatScreenState extends ConsumerState<AiChatScreen> {
  final _inputController = TextEditingController();
  final _scrollController = ScrollController();
  final _menuKey = GlobalKey();
  bool _sentInitialPrompt = false;
  bool _reflectionReviewDeclined = false;

  @override
  void initState() {
    super.initState();
    final prompt = widget.initialPrompt?.trim();
    if (prompt != null && prompt.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _sentInitialPrompt) return;
        if (!ref.read(aiConfigProvider).isConfigured) return;
        _sentInitialPrompt = true;
        _handleSend(prompt);
      });
    }
  }

  List<String> _starterPrompts(AppLocalizations l10n) => [
        l10n.aiStarterPrompt1,
        l10n.aiStarterPrompt2,
        l10n.aiStarterPrompt3,
      ];

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  void _handleActionExecuted(AiToolCall call) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    switch (call) {
      case StartFocusSessionToolCall():
        Navigator.of(context).push(
          CupertinoPageRoute<void>(
            builder: (_) => const FocusSessionsScreen(),
          ),
        );
      case CreateProjectToolCall():
        appSnack(
          context,
          l10n.aiToolCreateProject(call.name),
          actionLabel: l10n.aiToolOpenBtn,
          onAction: () {
            if (!mounted) return;
            Navigator.of(context).push(
              CupertinoPageRoute<void>(
                builder: (_) => ProjectDetailsScreen(projectName: call.name),
              ),
            );
          },
        );
      default:
        appSnack(context, l10n.aiToolExecuted);
    }
  }

  Future<void> _handleSend([String? preset]) async {
    if (ref.read(aiIsStreamingProvider)) return;
    final text = (preset ?? _inputController.text).trim();
    if (text.isEmpty) return;

    final perms = ref.read(aiPermissionsProvider);
    final alreadyApproved = ref.read(aiReflectionSummaryApprovedProvider);
    if (!perms.allowReflections &&
        perms.allowReflectionSummary &&
        !alreadyApproved &&
        !_reflectionReviewDeclined) {
      final summary =
          ref.read(aiChatProvider.notifier).previewReflectionSummary();
      if (summary.count > 0 && mounted) {
        final approved =
            await showReflectionSummaryReviewSheet(context, summary);
        if (!mounted) return;
        ref.read(aiReflectionSummaryApprovedProvider.notifier).state =
            approved == true;
        if (approved != true) {
          _reflectionReviewDeclined = true;
        }
      }
    }

    if (preset == null) _inputController.clear();
    HapticFeedback.lightImpact();
    _scrollToBottom();
    await ref.read(aiChatProvider.notifier).sendMessage(text);
    _scrollToBottom();
  }

  String _activeModelSubtitle(AppLocalizations l10n, AiProviderConfig config) {
    if (config.type == AiProviderType.groqCloud) {
      return config.groqModel == AiProviderConfig.fastGroqModel
          ? l10n.aiModelCloudPrefix('GPT-OSS 20B')
          : l10n.aiModelCloudPrefix('Qwen 3.8 27B');
    }
    final spec = LocalModelSpec.catalog
        .where((m) => m.id == config.localModelId)
        .firstOrNull;
    return spec != null
        ? l10n.aiModelLocalPrefix(spec.displayName)
        : l10n.aiModelLocalUnset;
  }

  void _openModelSwitcher(BuildContext anchorContext) {
    HapticFeedback.selectionClick();
    final l10n = AppLocalizations.of(context);
    final config = ref.read(aiConfigProvider);
    final downloaded =
        ref.read(downloadedModelsProvider).valueOrNull ?? const {};
    final hasCloudKey =
        config.groqApiKey != null && config.groqApiKey!.trim().isNotEmpty;

    showAnchoredPopover<void>(
      anchorContext,
      width: 265,
      preferAbove: false,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasCloudKey) ...[
            PopoverActionRow(
              icon: config.type == AiProviderType.groqCloud &&
                      config.groqModel == AiProviderConfig.defaultGroqModel
                  ? Icons.check_circle_rounded
                  : Icons.cloud_outlined,
              color: const Color(0xFF007AFF),
              label: l10n.aiModelCloudPrefix('Qwen 3.8 27B'),
              onTap: () {
                Navigator.of(popCtx).pop();
                ref.read(aiConfigProvider.notifier).updateConfig(
                      config.copyWith(
                        type: AiProviderType.groqCloud,
                        groqModel: AiProviderConfig.defaultGroqModel,
                      ),
                    );
              },
            ),
            PopoverActionRow(
              icon: config.type == AiProviderType.groqCloud &&
                      config.groqModel == AiProviderConfig.fastGroqModel
                  ? Icons.check_circle_rounded
                  : Icons.cloud_outlined,
              color: const Color(0xFF007AFF),
              label: l10n.aiModelCloudPrefix('GPT-OSS 20B'),
              onTap: () {
                Navigator.of(popCtx).pop();
                ref.read(aiConfigProvider.notifier).updateConfig(
                      config.copyWith(
                        type: AiProviderType.groqCloud,
                        groqModel: AiProviderConfig.fastGroqModel,
                      ),
                    );
              },
            ),
          ],
          for (final spec in LocalModelSpec.catalog)
            if (downloaded.containsKey(spec.id))
              PopoverActionRow(
                icon: config.type == AiProviderType.localLlm &&
                        config.localModelId == spec.id
                    ? Icons.check_circle_rounded
                    : Icons.smartphone_rounded,
                color: const Color(0xFF5856D6),
                label: l10n.aiModelLocalPrefix(spec.displayName),
                onTap: () {
                  Navigator.of(popCtx).pop();
                  ref.read(aiConfigProvider.notifier).updateConfig(
                        config.copyWith(
                          type: AiProviderType.localLlm,
                          localModelId: spec.id,
                          localModelPath: downloaded[spec.id],
                        ),
                      );
                },
              ),
          PopoverActionRow(
            icon: Icons.tune_rounded,
            color: const Color(0xFF34C759),
            label: l10n.aiManageModelsAndSettings,
            onTap: () {
              Navigator.of(popCtx).pop();
              Navigator.of(context).push(
                CupertinoPageRoute<void>(
                  builder: (_) => const AiSettingsPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _openMenu(BuildContext anchorContext) {
    HapticFeedback.selectionClick();
    final l10n = AppLocalizations.of(context);
    final sessions = ref.read(aiSessionsProvider);
    final activeId = ref.read(aiActiveSessionIdProvider);
    showAnchoredPopover<void>(
      anchorContext,
      width: 245,
      preferAbove: false,
      builder: (popCtx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PopoverActionRow(
            icon: Icons.add_comment_outlined,
            color: const Color(0xFF5856D6),
            label: l10n.aiMenuNewChat,
            onTap: () {
              Navigator.of(popCtx).pop();
              ref.read(aiChatProvider.notifier).startNewSession();
            },
          ),
          if (sessions.isNotEmpty)
            PopoverActionRow(
              icon: Icons.history_rounded,
              color: const Color(0xFFFF9500),
              label: l10n.aiMenuPreviousChatsCount(sessions.length),
              onTap: () {
                Navigator.of(popCtx).pop();
                _showSessionsSheet(sessions, activeId);
              },
            ),
          PopoverActionRow(
            icon: Icons.tune_rounded,
            color: const Color(0xFF007AFF),
            label: l10n.aiMenuSettingsAndPermissions,
            onTap: () {
              Navigator.of(popCtx).pop();
              Navigator.of(context).push(
                CupertinoPageRoute<void>(
                  builder: (_) => const AiSettingsPage(),
                ),
              );
            },
          ),
          PopoverActionRow(
            icon: Icons.shield_outlined,
            color: const Color(0xFF34C759),
            label: l10n.aiMenuPreviewReflectionSummary,
            onTap: () async {
              Navigator.of(popCtx).pop();
              final summary =
                  ref.read(aiChatProvider.notifier).previewReflectionSummary();
              final approved =
                  await showReflectionSummaryReviewSheet(context, summary);
              if (approved != null) {
                ref.read(aiReflectionSummaryApprovedProvider.notifier).state =
                    approved;
              }
            },
          ),
          PopoverActionRow(
            icon: Icons.delete_outline_rounded,
            color: const Color(0xFFFF3B30),
            label: l10n.aiMenuDeleteCurrentChat,
            isDestructive: true,
            onTap: () {
              Navigator.of(popCtx).pop();
              ref.read(aiChatProvider.notifier).clearHistory();
            },
          ),
        ],
      ),
    );
  }

  void _showSessionsSheet(List<dynamic> sessions, String? activeId) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.aiPreviousChatsTitle,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: sessions.length,
                  separatorBuilder: (_, __) => Divider(
                    height: 1,
                    color: colorScheme.onSurface.withValues(alpha: 0.08),
                  ),
                  itemBuilder: (_, i) {
                    final s = sessions[i];
                    final isActive = s.id == activeId;
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        isActive
                            ? Icons.chat_bubble_rounded
                            : Icons.chat_bubble_outline_rounded,
                        color: isActive
                            ? colorScheme.primary
                            : colorScheme.onSurface.withValues(alpha: 0.55),
                        size: 19,
                      ),
                      title: Text(
                        s.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight:
                              isActive ? FontWeight.w800 : FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(l10n.aiMessagesCount(s.messages.length)),
                      onTap: () {
                        Navigator.of(ctx).pop();
                        ref.read(aiChatProvider.notifier).switchSession(s.id);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final config = ref.watch(aiConfigProvider);
    final chatAsync = ref.watch(aiChatProvider);
    final isStreaming = ref.watch(aiIsStreamingProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isLocal = config.type == AiProviderType.localLlm;
    final engineAccent =
        isLocal ? const Color(0xFF00A86B) : const Color(0xFF5856D6);

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              color: theme.scaffoldBackgroundColor.withValues(alpha: 0.65),
            ),
          ),
        ),
        titleSpacing: 0,
        title: Builder(
          builder: (titleCtx) => PressableScale(
            onTap: () => _openModelSwitcher(titleCtx),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        engineAccent,
                        engineAccent.withValues(alpha: 0.72),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: [
                      BoxShadow(
                        color: engineAccent.withValues(alpha: 0.28),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'RibatAI',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _activeModelSubtitle(l10n, config),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color:
                                colorScheme.onSurface.withValues(alpha: 0.68),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 14,
                          color: colorScheme.onSurface.withValues(alpha: 0.55),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        actions: [
          Builder(
            key: _menuKey,
            builder: (btnCtx) => IconButton(
              onPressed: () => _openMenu(btnCtx),
              icon: const Icon(Icons.more_horiz_rounded),
              tooltip: l10n.aiOptionsTooltip,
            ),
          ),
        ],
      ),
      body: AiAuroraBackground(
        isLocal: isLocal,
        isStreaming: isStreaming,
        child: SafeArea(
          bottom: false,
          child: !config.isConfigured
              ? const AiSetupView()
              : Column(
                  children: [
                    Expanded(
                      child: chatAsync.when(
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        error: (e, _) => Center(
                          child: Text(l10n.aiLoadHistoryError),
                        ),
                        data: (messages) {
                          if (messages.isEmpty) {
                            return _buildEmptyState(
                              l10n,
                              theme,
                              colorScheme,
                              engineAccent,
                            );
                          }
                          return ListView.builder(
                            controller: _scrollController,
                            physics: const BouncingScrollPhysics(
                              parent: AlwaysScrollableScrollPhysics(),
                            ),
                            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                            itemCount: messages.length,
                            itemBuilder: (_, index) {
                              final msg = messages[index];
                              final isLast = index == messages.length - 1;
                              final pendingCount = msg.proposedActions
                                  .where(
                                    (a) => a.status == ToolActionStatus.pending,
                                  )
                                  .length;
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  AiChatBubble(
                                    message: msg,
                                    accent: engineAccent,
                                    isStreaming: isStreaming &&
                                        isLast &&
                                        msg.role == AiRole.assistant,
                                  ),
                                  AiToolBatchBar(
                                    messageId: msg.id,
                                    pendingCount: pendingCount,
                                    accent: engineAccent,
                                  ),
                                  for (final action in msg.proposedActions)
                                    AiToolActionCard(
                                      messageId: msg.id,
                                      action: action,
                                      onActionExecuted: _handleActionExecuted,
                                      onRequestAdjust: (draft) {
                                        _inputController.text = draft;
                                        _inputController.selection =
                                            TextSelection.fromPosition(
                                          TextPosition(offset: draft.length),
                                        );
                                      },
                                    ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ),
                    _buildInputBar(
                      l10n,
                      theme,
                      colorScheme,
                      isStreaming,
                      engineAccent,
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(
    AppLocalizations l10n,
    ThemeData theme,
    ColorScheme colorScheme,
    Color accent,
  ) {
    final isDark = theme.brightness == Brightness.dark;
    final icons = [
      (Icons.schedule_rounded, const Color(0xFF007AFF)),
      (Icons.add_task_rounded, const Color(0xFF34C759)),
      (Icons.auto_stories_rounded, const Color(0xFFAF52DE)),
    ];
    final prompts = _starterPrompts(l10n);

    return ListView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(18, 36, 18, 18),
      children: [
        Center(
          child: Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  accent,
                  accent.withValues(alpha: 0.62),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: accent.withValues(alpha: 0.35),
                  blurRadius: 28,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white,
              size: 34,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Center(
          child: Text(
            l10n.aiEmptyStateGreeting,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ),
        const SizedBox(height: 22),
        for (var i = 0; i < prompts.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: StaggeredEntrance(
              index: i,
              child: PressableScale(
                onTap: () => _handleSend(prompts[i]),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF131D30).withValues(alpha: 0.72)
                            : Colors.white.withValues(alpha: 0.78),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.10)
                              : accent.withValues(alpha: 0.16),
                          width: 0.8,
                        ),
                      ),
                      child: Row(
                        children: [
                          SquircleIconBadge(
                            icon: icons[i % icons.length].$1,
                            color: icons[i % icons.length].$2,
                            size: 36,
                            iconSize: 18,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              prompts[i],
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 13,
                            color:
                                colorScheme.onSurface.withValues(alpha: 0.35),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildInputBar(
    AppLocalizations l10n,
    ThemeData theme,
    ColorScheme colorScheme,
    bool isStreaming,
    Color accent,
  ) {
    final isDark = theme.brightness == Brightness.dark;
    final quickActions = [
      (
        l10n.aiQuickAddTaskChip,
        Icons.add_task_rounded,
        l10n.aiQuickAddTaskPrompt,
      ),
      (
        l10n.aiQuickNewProjectChip,
        Icons.create_new_folder_outlined,
        l10n.aiQuickNewProjectPrompt,
      ),
      (
        l10n.aiQuickFocusChip,
        Icons.timer_outlined,
        l10n.aiQuickFocusPrompt,
      ),
      (
        l10n.aiQuickReflectChip,
        Icons.auto_stories_outlined,
        l10n.aiQuickReflectPrompt,
      ),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Quick-action shortcut pills
            SizedBox(
              height: 36,
              child: EdgeFadeHorizontalList(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                children: [
                  for (final qa in quickActions)
                    SelectablePill(
                      label: qa.$1,
                      icon: qa.$2,
                      selected: false,
                      compact: true,
                      color: accent,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        _handleSend(qa.$3);
                      },
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Floating frosted glass composer dock
            ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF131D30).withValues(alpha: 0.84)
                        : Colors.white.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: isStreaming
                          ? accent.withValues(alpha: 0.45)
                          : (isDark
                              ? Colors.white.withValues(alpha: 0.12)
                              : accent.withValues(alpha: 0.18)),
                      width: 0.9,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: accent.withValues(alpha: isDark ? 0.14 : 0.10),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          minLines: 1,
                          maxLines: 4,
                          textDirection: Directionality.of(context),
                          textAlign: TextAlign.start,
                          textInputAction: TextInputAction.send,
                          onSubmitted: (_) => _handleSend(),
                          decoration: InputDecoration(
                            hintText: l10n.aiInputHint,
                            hintTextDirection: Directionality.of(context),
                            filled: false,
                            fillColor: Colors.transparent,
                            hoverColor: Colors.transparent,
                            focusColor: Colors.transparent,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 10,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      PressableScale(
                        onTap: isStreaming
                            ? () {
                                HapticFeedback.selectionClick();
                                ref
                                    .read(aiChatProvider.notifier)
                                    .stopGeneration();
                              }
                            : () => _handleSend(),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: isStreaming
                                  ? const [
                                      Color(0xFFFF453A),
                                      Color(0xFFFF3B30),
                                    ]
                                  : [
                                      accent,
                                      accent.withValues(alpha: 0.78),
                                    ],
                            ),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: (isStreaming
                                        ? const Color(0xFFFF3B30)
                                        : accent)
                                    .withValues(alpha: 0.32),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            transitionBuilder: (child, anim) => ScaleTransition(
                              scale: anim,
                              child: child,
                            ),
                            child: Icon(
                              isStreaming
                                  ? Icons.stop_rounded
                                  : Icons.arrow_upward_rounded,
                              key: ValueKey(isStreaming),
                              color: Colors.white,
                              size: 21,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
