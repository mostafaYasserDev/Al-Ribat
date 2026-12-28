import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:llamadart/llamadart.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/errors/error_reporter.dart';
import '../domain/ai_message.dart';

class LocalLlmClient {
  LlamaEngine? _engine;
  String? _loadedModelPath;
  Timer? _idleTimer;
  Future<void>? _pendingTitle;

  /// Frees the model from RAM after this much inactivity (protects against
  /// the Android OOM killer on low-memory phones).
  static const Duration idleUnloadAfter = Duration(minutes: 3);

  /// Uses only the performance cores: half of the logical cores, 2..4.
  @visibleForTesting
  static int recommendedThreads([int? cores]) {
    final n = cores ?? Platform.numberOfProcessors;
    return (n ~/ 2).clamp(2, 4);
  }

  /// Removes Qwen3-style `<think>...</think>` blocks (also unterminated ones).
  @visibleForTesting
  static String stripThinking(String text) {
    var out = text.replaceAll(
      RegExp(r'<think>[\s\S]*?</think>', multiLine: true),
      '',
    );
    final open = out.indexOf('<think>');
    if (open >= 0) out = out.substring(0, open);
    return out.replaceAll('</think>', '').trimLeft();
  }

  Future<void> _ensureLoaded(String modelPath) async {
    if (_engine == null || _loadedModelPath != modelPath) {
      await _engine?.dispose();
      final threads = recommendedThreads();
      try {
        _engine = await LlamaEngine.load(
          LlamaModel(ModelSource.path(modelPath)),
          params: ModelParams(
            contextSize: 1536,
            numberOfThreads: threads,
            gpuLayers: 0,
            preferredBackend: GpuBackend.cpu,
          ),
        );
      } catch (e, st) {
        reportError('LocalLlmClient.loadFallback', e, st);
        _engine = await LlamaEngine.load(
          LlamaModel(ModelSource.path(modelPath)),
          params: ModelParams(
            contextSize: 1024,
            numberOfThreads: threads,
            gpuLayers: 0,
            preferredBackend: GpuBackend.cpu,
          ),
        );
      }
      _loadedModelPath = modelPath;
    }
  }

  void _armIdleTimer() {
    _idleTimer?.cancel();
    _idleTimer = Timer(idleUnloadAfter, () {
      unawaited(dispose());
    });
  }

  Stream<String> streamChat({
    required String modelPath,
    required String systemPrompt,
    required List<AiMessage> history,
    bool Function()? isCancelled,
  }) async* {
    final file = File(modelPath);
    if (!await file.exists()) {
      throw ValidationFailure(
        ActiveL10n.current.aiErrLocalModelMissing,
      );
    }

    _idleTimer?.cancel();
    // A background title job must never delay or collide with a real chat.
    if (_pendingTitle != null) {
      _engine?.cancelGeneration();
      try {
        await _pendingTitle;
      } catch (_) {}
    }

    try {
      await _ensureLoaded(modelPath);

      final validHistory =
          history.where((m) => !m.isError && m.role != AiRole.system).toList();
      final recentHistory = validHistory.length > 6
          ? validHistory.sublist(validHistory.length - 6)
          : validHistory;

      final messages = <LlamaChatMessage>[
        LlamaChatMessage.fromText(
          role: LlamaChatRole.system,
          text: systemPrompt,
        ),
        for (final m in recentHistory)
          if (m.role == AiRole.user)
            LlamaChatMessage.fromText(
              role: LlamaChatRole.user,
              text: m.content,
            )
          else if (m.role == AiRole.assistant)
            LlamaChatMessage.fromText(
              role: LlamaChatRole.assistant,
              text: m.content,
            ),
      ];

      final engine = _engine;
      if (engine == null) {
        throw ValidationFailure(
          ActiveL10n.current.aiErrLocalModelMissing,
        );
      }
      final stream = engine
          .create(
            messages,
            enableThinking: false,
            params: const GenerationParams(
              maxTokens: 280,
              temp: 0.7,
              topP: 0.8,
              topK: 20,
              penalty: 1.1,
              presencePenalty: 1.5,
              penaltyLastN: 256,
              reusePromptPrefix: false,
            ),
          )
          .textDeltas();

      // Streaming filter that hides any <think>…</think> block.
      var inThink = false;
      var carry = '';
      await for (final token in stream) {
        if (isCancelled?.call() == true) {
          _engine?.cancelGeneration();
          break;
        }
        if (token.isEmpty) continue;
        var chunk = carry + token;
        carry = '';
        final out = StringBuffer();
        while (chunk.isNotEmpty) {
          if (inThink) {
            final end = chunk.indexOf('</think>');
            if (end < 0) {
              chunk = '';
            } else {
              inThink = false;
              chunk = chunk.substring(end + 8).trimLeft();
            }
          } else {
            final start = chunk.indexOf('<think>');
            if (start >= 0) {
              out.write(chunk.substring(0, start));
              inThink = true;
              chunk = chunk.substring(start + 7);
            } else {
              // Hold back a possible partial "<think" tag at the end.
              final lt = chunk.lastIndexOf('<');
              if (lt >= 0 && chunk.length - lt < 7) {
                out.write(chunk.substring(0, lt));
                carry = chunk.substring(lt);
              } else {
                out.write(chunk);
              }
              chunk = '';
            }
          }
        }
        final s = out.toString();
        if (s.isNotEmpty) yield s;
      }
      if (carry.isNotEmpty && !inThink && !carry.startsWith('<think')) {
        yield carry;
      }
    } on LlamaException catch (e, st) {
      reportError('LocalLlmClient.streamChat', e, st);
      throw UnknownFailure(
        fallback: ActiveL10n.current.aiErrLocalModelRun,
        debugMessage: e.toString(),
      );
    } catch (e) {
      throw AppFailure.from(
        e,
        fallback: ActiveL10n.current.aiErrLocalModelUnexpected,
      );
    } finally {
      _armIdleTimer();
    }
  }

  /// Generates a short conversation title in the background. Returns `null`
  /// on any failure/timeout so callers simply keep the fallback title.
  /// Safe against app close: it never throws and is bounded by [timeout].
  Future<String?> generateTitle({
    required String modelPath,
    required String userText,
    required String assistantText,
    required String instruction,
    Duration timeout = const Duration(seconds: 25),
  }) {
    final completer = Completer<String?>();
    final job = () async {
      try {
        if (!await File(modelPath).exists()) {
          completer.complete(null);
          return;
        }
        _idleTimer?.cancel();
        await _ensureLoaded(modelPath);
        final engine = _engine;
        if (engine == null) {
          completer.complete(null);
          return;
        }
        String clip(String s, int n) => s.length > n ? s.substring(0, n) : s;
        final buf = StringBuffer();
        final stream = engine.create(
          [
            LlamaChatMessage.fromText(
              role: LlamaChatRole.system,
              text: instruction,
            ),
            LlamaChatMessage.fromText(
              role: LlamaChatRole.user,
              text: '${clip(userText, 300)}\n---\n${clip(assistantText, 300)}',
            ),
          ],
          enableThinking: false,
          params: const GenerationParams(
            maxTokens: 24,
            temp: 0.2,
            topP: 0.8,
            topK: 20,
            penalty: 1.1,
            reusePromptPrefix: false,
          ),
        ).textDeltas();
        await for (final t in stream) {
          buf.write(t);
          if (buf.length > 120) {
            _engine?.cancelGeneration();
            break;
          }
        }
        completer.complete(stripThinking(buf.toString()));
      } catch (_) {
        if (!completer.isCompleted) completer.complete(null);
      } finally {
        _armIdleTimer();
      }
    }();
    _pendingTitle = job.whenComplete(() => _pendingTitle = null);
    return completer.future.timeout(timeout, onTimeout: () {
      _engine?.cancelGeneration();
      return null;
    });
  }

  Future<void> dispose() async {
    _idleTimer?.cancel();
    _idleTimer = null;
    final engine = _engine;
    if (engine != null) {
      try {
        engine.cancelGeneration();
      } catch (_) {}
      final pending = _pendingTitle;
      if (pending != null) {
        await pending.timeout(
          const Duration(seconds: 2),
          onTimeout: () {},
        );
      }
      if (identical(_engine, engine)) {
        _engine = null;
        _loadedModelPath = null;
      }
      await engine.dispose();
    } else {
      _engine = null;
      _loadedModelPath = null;
    }
  }
}
