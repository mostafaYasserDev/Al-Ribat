import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../application/providers.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/error_reporter.dart';
import '../data/ai_conversation_hive_repo.dart';
import '../data/ai_settings_hive_repo.dart';
import '../data/ai_tool_parser.dart';
import '../data/groq_client.dart';
import '../data/local_context_builder.dart';
import '../data/local_llm_client.dart';
import '../data/local_reflection_summarizer.dart';
import '../data/model_download_manager.dart';
export '../data/model_download_manager.dart'
    show ModelDownloadProgress, ModelDownloadStatus;
import '../domain/ai_chat_session.dart';
import '../domain/ai_context_snapshot.dart';
import '../domain/ai_local_model_spec.dart';
import '../domain/ai_message.dart';
import '../domain/ai_permissions.dart';
import '../domain/ai_provider_config.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/ai_tool_call.dart';
import '../domain/ai_user_style_profile.dart';
import 'ai_prompt_builder.dart';
import 'ai_tool_executor.dart';

const _styleProfileKey = 'ai_user_style_profile_v1';

class AiUserStyleNotifier extends Notifier<AiUserStyleProfile> {
  @override
  AiUserStyleProfile build() {
    final box = ref.watch(metaBoxProvider);
    final raw = box.get(_styleProfileKey);
    if (raw == null) return const AiUserStyleProfile();
    try {
      return AiUserStyleProfile.fromJson(
        jsonDecode(raw) as Map<String, dynamic>,
      );
    } catch (_) {
      return const AiUserStyleProfile();
    }
  }

  Future<void> updateProfile(AiUserStyleProfile next) async {
    state = next;
    final box = ref.read(metaBoxProvider);
    await box.put(_styleProfileKey, jsonEncode(next.toJson()));
  }

  Future<void> reset() => updateProfile(const AiUserStyleProfile());
}

final aiUserStyleProvider =
    NotifierProvider<AiUserStyleNotifier, AiUserStyleProfile>(
  AiUserStyleNotifier.new,
);

final aiSettingsRepoProvider = Provider<AiSettingsHiveRepo>((ref) {
  return AiSettingsHiveRepo(ref.watch(metaBoxProvider));
});

final aiConversationRepoProvider = Provider<AiConversationHiveRepo>((ref) {
  return AiConversationHiveRepo(ref.watch(metaBoxProvider));
});

final groqClientProvider = Provider<GroqClient>((ref) => GroqClient());

final localLlmClientProvider = Provider<LocalLlmClient>((ref) {
  final client = LocalLlmClient();
  ref.onDispose(client.dispose);
  return client;
});

final modelDownloadManagerProvider =
    Provider<ModelDownloadManager>((ref) => ModelDownloadManager());

final downloadedModelsProvider =
    FutureProvider<Map<String, String>>((ref) async {
  final manager = ref.read(modelDownloadManagerProvider);
  final result = <String, String>{};
  for (final spec in LocalModelSpec.catalog) {
    final path = await manager.getDownloadedModelPath(spec);
    if (path != null) {
      result[spec.id] = path;
    }
  }
  return result;
});

class AiModelDownloadState {
  const AiModelDownloadState({
    this.activeSpec,
    this.progress =
        const ModelDownloadProgress(status: ModelDownloadStatus.idle),
  });

  final LocalModelSpec? activeSpec;
  final ModelDownloadProgress progress;

  bool get isDownloading => progress.status == ModelDownloadStatus.downloading;
}

final aiDownloadSheetOpenProvider = StateProvider<bool>((ref) => false);

final aiModelDownloadProvider =
    NotifierProvider<AiModelDownloadNotifier, AiModelDownloadState>(
  AiModelDownloadNotifier.new,
);

class AiModelDownloadNotifier extends Notifier<AiModelDownloadState> {
  StreamSubscription<ModelDownloadProgress>? _sub;
  Future<void>? _activeStreamClosing;
  bool _cancelled = false;
  bool _paused = false;
  bool _disposed = false;
  DateTime _lastNotifyAt = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  AiModelDownloadState build() {
    ref.onDispose(() {
      _disposed = true;
      _cancelled = true;
      _sub?.cancel();
    });
    return const AiModelDownloadState();
  }

  Future<void> startDownload(LocalModelSpec spec) async {
    if (state.isDownloading) return;
    // Wait for any previous paused/cancelled stream to fully close its IOSink
    // before opening the same .part file for append/write.
    if (_activeStreamClosing != null) {
      await _activeStreamClosing;
    }
    if (_disposed || state.isDownloading) return;
    _cancelled = false;
    _paused = false;
    await _sub?.cancel();
    _sub = null;

    state = AiModelDownloadState(
      activeSpec: spec,
      progress: const ModelDownloadProgress(
        status: ModelDownloadStatus.downloading,
      ),
    );

    final manager = ref.read(modelDownloadManagerProvider);
    final notifications = ref.read(notificationServiceProvider);
    _sub = manager
        .downloadModel(
      spec,
      isCancelled: () => _cancelled,
      isPaused: () => _paused,
    )
        .listen(
      (p) async {
        state = AiModelDownloadState(activeSpec: spec, progress: p);
        if (p.status == ModelDownloadStatus.downloading) {
          final now = DateTime.now();
          if (now.difference(_lastNotifyAt).inMilliseconds >= 1000) {
            _lastNotifyAt = now;
            await notifications.showModelDownloadProgress(
              modelName: spec.displayName,
              receivedBytes: p.receivedBytes,
              totalBytes: p.totalBytes,
              bytesPerSecond: p.bytesPerSecond,
            );
          }
        } else if (p.status == ModelDownloadStatus.paused) {
          await notifications.showModelDownloadPaused(
            modelName: spec.displayName,
            receivedBytes: p.receivedBytes,
            totalBytes: p.totalBytes,
          );
        } else if (p.status == ModelDownloadStatus.completed &&
            p.filePath != null) {
          await notifications.showModelDownloadComplete(
            modelName: spec.displayName,
          );
          final current = ref.read(aiConfigProvider);
          await ref.read(aiConfigProvider.notifier).updateConfig(
                current.copyWith(
                  type: AiProviderType.localLlm,
                  localModelId: spec.id,
                  localModelPath: p.filePath,
                  hasCompletedOnboarding: true,
                ),
              );
          ref.invalidate(downloadedModelsProvider);
          Future.delayed(const Duration(seconds: 4), () {
            if (_disposed) return;
            if (state.progress.status == ModelDownloadStatus.completed &&
                state.activeSpec?.id == spec.id) {
              state = const AiModelDownloadState();
            }
          });
        } else if (p.status == ModelDownloadStatus.error) {
          await notifications.showModelDownloadPaused(
            modelName: spec.displayName,
            receivedBytes: p.receivedBytes,
            totalBytes: p.totalBytes,
          );
        }
      },
      onError: (Object error, StackTrace stack) {
        state = AiModelDownloadState(
          activeSpec: spec,
          progress: ModelDownloadProgress(
            status: ModelDownloadStatus.paused,
            receivedBytes: state.progress.receivedBytes,
            totalBytes: state.progress.totalBytes,
            errorMessage: AppFailure.from(error).userMessage,
          ),
        );
      },
    );
  }

  Future<void> pauseDownload() async {
    if (!state.isDownloading) return;
    _paused = true;
    final prevSub = _sub;
    _sub = null;
    if (prevSub != null) {
      _activeStreamClosing = prevSub.cancel().whenComplete(() {
        _activeStreamClosing = null;
      });
      await _activeStreamClosing;
    }
    if (_disposed) return;
    final spec = state.activeSpec;
    final p = state.progress;
    if (spec != null) {
      state = AiModelDownloadState(
        activeSpec: spec,
        progress: ModelDownloadProgress(
          status: ModelDownloadStatus.paused,
          receivedBytes: p.receivedBytes,
          totalBytes: p.totalBytes,
        ),
      );
      await ref.read(notificationServiceProvider).showModelDownloadPaused(
            modelName: spec.displayName,
            receivedBytes: p.receivedBytes,
            totalBytes: p.totalBytes,
          );
    }
  }

  Future<void> cancelDownload() async {
    _cancelled = true;
    final spec = state.activeSpec;
    final prevSub = _sub;
    _sub = null;
    if (prevSub != null) {
      _activeStreamClosing = prevSub.cancel().whenComplete(() {
        _activeStreamClosing = null;
      });
    }
    if (_activeStreamClosing != null) {
      await _activeStreamClosing;
    }
    if (spec != null) {
      await ref.read(modelDownloadManagerProvider).deleteModel(spec);
    }
    await ref
        .read(notificationServiceProvider)
        .cancelModelDownloadNotification();
    if (!_disposed) {
      state = const AiModelDownloadState();
    }
  }

  void clearStatus() {
    if (!state.isDownloading) {
      state = const AiModelDownloadState();
    }
  }
}

final aiConfigProvider =
    NotifierProvider<AiConfigNotifier, AiProviderConfig>(AiConfigNotifier.new);

class AiConfigNotifier extends Notifier<AiProviderConfig> {
  @override
  AiProviderConfig build() {
    return ref.read(aiSettingsRepoProvider).loadConfig();
  }

  Future<void> updateConfig(AiProviderConfig next) async {
    state = next;
    await ref.read(aiSettingsRepoProvider).saveConfig(next);
  }
}

final aiCloudPermissionsProvider =
    NotifierProvider<AiCloudPermissionsNotifier, AiPermissions>(
  AiCloudPermissionsNotifier.new,
);

class AiCloudPermissionsNotifier extends Notifier<AiPermissions> {
  @override
  AiPermissions build() {
    return ref
        .read(aiSettingsRepoProvider)
        .loadPermissions(AiProviderType.groqCloud);
  }

  Future<void> updatePermissions(AiPermissions next) async {
    state = next;
    await ref
        .read(aiSettingsRepoProvider)
        .savePermissions(next, AiProviderType.groqCloud);
  }
}

final aiLocalPermissionsProvider =
    NotifierProvider<AiLocalPermissionsNotifier, AiPermissions>(
  AiLocalPermissionsNotifier.new,
);

class AiLocalPermissionsNotifier extends Notifier<AiPermissions> {
  @override
  AiPermissions build() {
    return ref
        .read(aiSettingsRepoProvider)
        .loadPermissions(AiProviderType.localLlm);
  }

  Future<void> updatePermissions(AiPermissions next) async {
    state = next;
    await ref
        .read(aiSettingsRepoProvider)
        .savePermissions(next, AiProviderType.localLlm);
  }
}

/// Active permissions matching the currently selected provider.
final aiPermissionsProvider = Provider<AiPermissions>((ref) {
  final type = ref.watch(aiConfigProvider.select((c) => c.type));
  return type == AiProviderType.localLlm
      ? ref.watch(aiLocalPermissionsProvider)
      : ref.watch(aiCloudPermissionsProvider);
});

final aiReflectionSummaryApprovedProvider = StateProvider<bool>((ref) => false);

final aiIsStreamingProvider = StateProvider<bool>((ref) => false);

final aiSessionsProvider = StateProvider<List<AiChatSession>>((ref) {
  return ref.read(aiConversationRepoProvider).loadSessions();
});

final aiActiveSessionIdProvider = StateProvider<String?>((ref) {
  final repo = ref.read(aiConversationRepoProvider);
  final sessions = ref.read(aiSessionsProvider);
  final savedId = repo.getActiveSessionId();
  if (savedId != null && sessions.any((s) => s.id == savedId)) {
    return savedId;
  }
  return sessions.firstOrNull?.id;
});

final aiChatProvider =
    AsyncNotifierProvider<AiChatNotifier, List<AiMessage>>(AiChatNotifier.new);

class AiChatNotifier extends AsyncNotifier<List<AiMessage>> {
  static const _contextBuilder = LocalContextBuilder();
  static const _summarizer = LocalReflectionSummarizer();
  static const _toolParser = AiToolParser();
  static const _toolExecutor = AiToolExecutor();

  bool _cancelRequested = false;

  @override
  Future<List<AiMessage>> build() async {
    final sessions = ref.read(aiSessionsProvider);
    final activeId = ref.read(aiActiveSessionIdProvider);
    final active = sessions.where((s) => s.id == activeId).firstOrNull;
    return active?.messages ?? const [];
  }

  void stopGeneration() {
    _cancelRequested = true;
  }

  Future<void> startNewSession() async {
    if (ref.read(aiIsStreamingProvider)) return;
    final id = 's_${DateTime.now().microsecondsSinceEpoch}';
    final session = AiChatSession(
      id: id,
      title: ActiveL10n.current.aiChatNewTitle,
      updatedAt: DateTime.now(),
    );
    final next = [session, ...ref.read(aiSessionsProvider)];
    ref.read(aiSessionsProvider.notifier).state = next;
    ref.read(aiActiveSessionIdProvider.notifier).state = id;
    await ref.read(aiConversationRepoProvider).saveSessions(next);
    await ref.read(aiConversationRepoProvider).setActiveSessionId(id);
    state = const AsyncData([]);
  }

  Future<void> switchSession(String sessionId) async {
    if (ref.read(aiIsStreamingProvider)) return;
    final sessions = ref.read(aiSessionsProvider);
    final target = sessions.where((s) => s.id == sessionId).firstOrNull;
    if (target == null) return;
    ref.read(aiActiveSessionIdProvider.notifier).state = sessionId;
    await ref.read(aiConversationRepoProvider).setActiveSessionId(sessionId);
    state = AsyncData(target.messages);
  }

  Future<void> _persistMessages(List<AiMessage> messages) async {
    final repo = ref.read(aiConversationRepoProvider);
    var sessions = ref.read(aiSessionsProvider);
    var activeId = ref.read(aiActiveSessionIdProvider);

    if (activeId == null || !sessions.any((s) => s.id == activeId)) {
      activeId = 's_${DateTime.now().microsecondsSinceEpoch}';
      final firstUser =
          messages.where((m) => m.role == AiRole.user).firstOrNull?.content ??
              ActiveL10n.current.aiChatNewTitle;
      final title =
          firstUser.length > 34 ? '${firstUser.substring(0, 34)}…' : firstUser;
      sessions = [
        AiChatSession(
          id: activeId,
          title: title,
          updatedAt: DateTime.now(),
          messages: messages,
        ),
        ...sessions,
      ];
      ref.read(aiActiveSessionIdProvider.notifier).state = activeId;
      await repo.setActiveSessionId(activeId);
    } else {
      final firstUser =
          messages.where((m) => m.role == AiRole.user).firstOrNull?.content;
      sessions = [
        for (final s in sessions)
          if (s.id == activeId)
            s.copyWith(
              title: ((s.title == 'محادثة جديدة' ||
                          s.title == ActiveL10n.current.aiChatNewTitle) &&
                      firstUser != null)
                  ? (firstUser.length > 34
                      ? '${firstUser.substring(0, 34)}…'
                      : firstUser)
                  : s.title,
              updatedAt: DateTime.now(),
              messages: messages,
            )
          else
            s,
      ];
      sessions.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    }

    ref.read(aiSessionsProvider.notifier).state = sessions;
    await repo.saveSessions(sessions);
  }

  Future<void> executeAllPendingActions(String messageId) async {
    final currentList = state.valueOrNull ?? const <AiMessage>[];
    final targetMsg = currentList.where((m) => m.id == messageId).firstOrNull;
    if (targetMsg == null) return;
    final pendingIds = targetMsg.proposedActions
        .where((a) => a.status == ToolActionStatus.pending)
        .map((a) => a.id)
        .toList();
    for (final id in pendingIds) {
      await executeProposedAction(messageId, id);
    }
  }

  Future<void> executeProposedAction(String messageId, String actionId) async {
    final currentList = state.valueOrNull ?? const <AiMessage>[];
    AiToolCall? targetCall;
    for (final msg in currentList) {
      if (msg.id != messageId) continue;
      final found =
          msg.proposedActions.where((a) => a.id == actionId).firstOrNull;
      if (found != null && found.status == ToolActionStatus.pending) {
        targetCall = found.call;
      }
    }
    if (targetCall == null) return;
    try {
      await _toolExecutor.execute(ref, targetCall);
      await _updateActionStatus(messageId, actionId, ToolActionStatus.executed);
    } catch (e, st) {
      reportError('AiChatNotifier.executeProposedAction', e, st);
      rethrow;
    }
  }

  Future<void> dismissProposedAction(String messageId, String actionId) async {
    await _updateActionStatus(messageId, actionId, ToolActionStatus.dismissed);
  }

  Future<void> _updateActionStatus(
    String messageId,
    String actionId,
    ToolActionStatus status,
  ) async {
    final currentList = state.valueOrNull ?? const <AiMessage>[];
    final next = [
      for (final msg in currentList)
        if (msg.id == messageId)
          msg.copyWith(
            proposedActions: [
              for (final a in msg.proposedActions)
                if (a.id == actionId) a.copyWith(status: status) else a,
            ],
          )
        else
          msg,
    ];
    state = AsyncData(next);
    await _persistMessages(next);
  }

  ReflectionSummary previewReflectionSummary() {
    final reflections = ref.read(reflectionsProvider).valueOrNull ?? const [];
    return _summarizer.summarize(reflections);
  }

  Future<void> clearHistory() async {
    if (ref.read(aiIsStreamingProvider)) {
      stopGeneration();
    }
    final activeId = ref.read(aiActiveSessionIdProvider);
    final nextSessions =
        ref.read(aiSessionsProvider).where((s) => s.id != activeId).toList();
    ref.read(aiSessionsProvider.notifier).state = nextSessions;
    final nextActiveId = nextSessions.firstOrNull?.id;
    ref.read(aiActiveSessionIdProvider.notifier).state = nextActiveId;
    final repo = ref.read(aiConversationRepoProvider);
    await repo.saveSessions(nextSessions);
    await repo.setActiveSessionId(nextActiveId ?? '');
    state = AsyncData(nextSessions.firstOrNull?.messages ?? const []);
  }

  Future<void> sendMessage(String rawText) async {
    final text = rawText.trim();
    if (text.isEmpty || ref.read(aiIsStreamingProvider)) return;

    final config = ref.read(aiConfigProvider);
    if (!config.isConfigured) {
      await _appendSystemNotice(
        config.type == AiProviderType.localLlm
            ? ActiveL10n.current.aiNeedLocalModelFirst
            : ActiveL10n.current.aiNeedGroqKeyFirst,
      );
      return;
    }

    final currentList = state.valueOrNull ?? const <AiMessage>[];
    final userMsg = AiMessage(
      id: 'u_${DateTime.now().microsecondsSinceEpoch}',
      role: AiRole.user,
      content: text,
      createdAt: DateTime.now(),
    );
    final assistantId = 'a_${DateTime.now().microsecondsSinceEpoch + 1}';
    final placeholder = AiMessage(
      id: assistantId,
      role: AiRole.assistant,
      content: '',
      createdAt: DateTime.now(),
    );

    final withUser = [...currentList, userMsg];
    final originSessionId = ref.read(aiActiveSessionIdProvider);
    state = AsyncData([...withUser, placeholder]);
    _cancelRequested = false;
    ref.read(aiIsStreamingProvider.notifier).state = true;
    List<AiMessage>? pendingTitleMessages;
    String? pendingTitleSessionId;

    try {
      final isLocal = config.type == AiProviderType.localLlm;
      final systemPrompt = _buildSystemPrompt(isLocal: isLocal);
      final buffer = StringBuffer();

      final tokenStream = switch (config.type) {
        AiProviderType.groqCloud => ref.read(groqClientProvider).streamChat(
              apiKey: config.groqApiKey!,
              model: config.groqModel,
              systemPrompt: systemPrompt,
              history: withUser,
            ),
        AiProviderType.localLlm => ref.read(localLlmClientProvider).streamChat(
              modelPath: config.localModelPath!,
              systemPrompt: systemPrompt,
              history: withUser,
              isCancelled: () => _cancelRequested,
            ),
      };

      await for (final token in tokenStream) {
        if (_cancelRequested) break;
        if (originSessionId != null &&
            ref.read(aiActiveSessionIdProvider) != originSessionId) {
          // Session was switched or deleted mid-stream; stop updating UI state.
          break;
        }
        buffer.write(token);
        final updated = placeholder.copyWith(content: buffer.toString());
        state = AsyncData([...withUser, updated]);
      }

      if (originSessionId != null &&
          ref.read(aiActiveSessionIdProvider) != originSessionId) {
        // Session was deleted or switched while streaming; do not pollute it.
        return;
      }

      final parsed = _toolParser.parse(
        buffer.toString(),
        messageId: assistantId,
      );
      final finalContent = parsed.cleanText.isEmpty && parsed.actions.isEmpty
          ? (_cancelRequested
              ? ActiveL10n.current.aiGenerationStopped
              : ActiveL10n.current.aiEmptyReplyFallback)
          : (parsed.cleanText.isEmpty
              ? ActiveL10n.current.aiPreparedActionPrompt
              : parsed.cleanText);
      final finalMsg = placeholder.copyWith(
        content: finalContent,
        proposedActions: parsed.actions,
      );
      final saved = [...withUser, finalMsg];
      state = AsyncData(saved);
      await _persistMessages(saved);
      if (!_cancelRequested && !finalMsg.isError) {
        pendingTitleMessages = saved;
        pendingTitleSessionId = ref.read(aiActiveSessionIdProvider);
      }
    } catch (e) {
      if (originSessionId != null &&
          ref.read(aiActiveSessionIdProvider) != originSessionId) {
        return;
      }
      final failure = AppFailure.from(e);
      final errMsg = placeholder.copyWith(
        content: failure.userMessage,
        isError: true,
      );
      final saved = [...withUser, errMsg];
      state = AsyncData(saved);
      await _persistMessages(saved);
    } finally {
      _cancelRequested = false;
      ref.read(aiIsStreamingProvider.notifier).state = false;
    }

    if (pendingTitleMessages != null) {
      unawaited(_maybeGenerateSmartTitle(
        config: config,
        messages: pendingTitleMessages,
        sessionId: pendingTitleSessionId,
      ));
    }
  }

  static String _fallbackTitle(String firstUser) =>
      firstUser.length > 34 ? '${firstUser.substring(0, 34)}…' : firstUser;

  static const _titleInstruction =
      'Write a very short title (3 to 5 words) that names the topic of this '
      'conversation. Use the same language as the user. Output only the title: '
      'no quotes, no punctuation at the end, no explanation.';

  @visibleForTesting
  static String? sanitizeTitle(String? raw) {
    if (raw == null) return null;
    var t = raw
        .replaceAll(RegExp(r'<think>[\s\S]*?</think>'), '')
        .replaceAll(RegExp(r'[\r\n]+'), ' ')
        .replaceAll(RegExp('["“”«»`*#]'), '')
        .trim();
    t = t.replaceAll(RegExp(r'[.。:،,;!؟?\s]+$'), '').trim();
    if (t.length < 2 || t.length > 48) return null;
    return t;
  }

  /// Background, best-effort AI title for the first exchange of a session.
  /// Never blocks chat, never throws, and only replaces the auto fallback title.
  Future<void> _maybeGenerateSmartTitle({
    required AiProviderConfig config,
    required List<AiMessage> messages,
    required String? sessionId,
  }) async {
    try {
      if (sessionId == null) return;
      final users = messages.where((m) => m.role == AiRole.user).toList();
      final assistants = messages
          .where((m) => m.role == AiRole.assistant && !m.isError)
          .toList();
      if (users.length != 1 || assistants.isEmpty) return;
      final userText = users.first.content;
      final assistantText = assistants.first.content;
      final fallback = _fallbackTitle(userText);

      String? raw;
      if (config.type == AiProviderType.groqCloud) {
        final buf = StringBuffer();
        final stream = ref.read(groqClientProvider).streamChat(
          apiKey: config.groqApiKey!,
          model: config.groqModel,
          systemPrompt: _titleInstruction,
          history: [
            AiMessage(
              id: 't_${DateTime.now().microsecondsSinceEpoch}',
              role: AiRole.user,
              content:
                  '${userText.length > 300 ? userText.substring(0, 300) : userText}\n---\n${assistantText.length > 300 ? assistantText.substring(0, 300) : assistantText}',
              createdAt: DateTime.now(),
            ),
          ],
        );
        await for (final t in stream.timeout(const Duration(seconds: 12))) {
          buf.write(t);
          if (buf.length > 120) break;
        }
        raw = buf.toString();
      } else {
        // Local models are slow: skip if the user already sent another message.
        if (ref.read(aiIsStreamingProvider)) return;
        raw = await ref.read(localLlmClientProvider).generateTitle(
              modelPath: config.localModelPath!,
              userText: userText,
              assistantText: assistantText,
              instruction: _titleInstruction,
            );
      }

      final title = sanitizeTitle(raw);
      if (title == null) return;

      final sessions = ref.read(aiSessionsProvider);
      final idx = sessions.indexWhere((s) => s.id == sessionId);
      if (idx < 0) return;
      final current = sessions[idx];
      // Respect any title the session already received (renamed / switched).
      if (current.title != fallback) return;
      final next = [
        for (final s in sessions)
          if (s.id == sessionId) s.copyWith(title: title) else s,
      ];
      ref.read(aiSessionsProvider.notifier).state = next;
      await ref.read(aiConversationRepoProvider).saveSessions(next);
    } catch (e, st) {
      reportError('AiChatNotifier.smartTitle', e, st);
    }
  }

  Future<void> _appendSystemNotice(String message) async {
    final currentList = state.valueOrNull ?? const <AiMessage>[];
    final msg = AiMessage(
      id: 'err_${DateTime.now().microsecondsSinceEpoch}',
      role: AiRole.assistant,
      content: message,
      createdAt: DateTime.now(),
      isError: true,
    );
    final next = [...currentList, msg];
    state = AsyncData(next);
    await _persistMessages(next);
  }

  String _buildSystemPrompt({bool isLocal = false}) {
    final perms = ref.read(aiPermissionsProvider);
    final summaryApproved = ref.read(aiReflectionSummaryApprovedProvider);
    final activities = ref.read(activitiesProvider).valueOrNull ?? const [];
    final prayerSchedule = ref.read(prayerScheduleProvider).valueOrNull;
    final reflections = ref.read(reflectionsProvider).valueOrNull ?? const [];
    final sessions = ref.read(workSessionsProvider).valueOrNull ?? const [];
    final style = ref.read(aiUserStyleProvider);
    final settings =
        ref.read(settingsProvider).valueOrNull ?? AppSettings.defaults;
    final localeCode =
        settings.language.localeCode ?? ActiveL10n.current.localeName;

    final snapshot = _contextBuilder.build(
      permissions: perms,
      activities: activities,
      prayerSchedule: prayerSchedule,
      reflections: reflections,
      workSessions: sessions,
      reflectionSummaryApproved: summaryApproved,
    );

    return AiPromptBuilder.build(
      snapshot: snapshot,
      style: style,
      localeCode: localeCode,
      isLocal: isLocal,
    );
  }
}
