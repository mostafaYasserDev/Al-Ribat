import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';

import '../../../core/errors/app_failure.dart';
import '../domain/ai_message.dart';
import '../domain/ai_provider_config.dart';

class GroqClient {
  GroqClient({HttpClient? httpClient}) : _httpClient = httpClient;

  static final Uri _endpoint =
      Uri.parse('https://api.groq.com/openai/v1/chat/completions');

  final HttpClient? _httpClient;

  @visibleForTesting
  static List<Map<String, String>> buildRequestMessages({
    required String systemPrompt,
    required List<AiMessage> history,
  }) {
    final validHistory =
        history.where((m) => !m.isError && m.role != AiRole.system).toList();
    final recentHistory = validHistory.length > 16
        ? validHistory.sublist(validHistory.length - 16)
        : validHistory;
    return [
      {'role': 'system', 'content': systemPrompt},
      ...recentHistory.map(
        (m) => {
          'role': m.role == AiRole.user ? 'user' : 'assistant',
          'content': m.content,
        },
      ),
    ];
  }

  Stream<String> streamChat({
    required String apiKey,
    required String systemPrompt,
    required List<AiMessage> history,
    String model = AiProviderConfig.defaultGroqModel,
  }) async* {
    final trimmedKey = apiKey.trim();
    if (trimmedKey.isEmpty) {
      throw ValidationFailure(ActiveL10n.current.aiErrMissingGroqKey);
    }

    final client = _httpClient ?? HttpClient();
    client.connectionTimeout = const Duration(seconds: 20);
    final shouldClose = _httpClient == null;

    try {
      final req = await client.postUrl(_endpoint);
      req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $trimmedKey');

      final payload = <String, dynamic>{
        'model': model,
        'stream': true,
        'temperature': 0.55,
        'max_tokens': 1024,
        'messages': buildRequestMessages(
          systemPrompt: systemPrompt,
          history: history,
        ),
      };

      req.add(utf8.encode(jsonEncode(payload)));
      final res = await req.close().timeout(const Duration(seconds: 30));

      if (res.statusCode == 401 || res.statusCode == 403) {
        throw ValidationFailure(
          ActiveL10n.current.aiErrInvalidGroqKey,
        );
      }
      if (res.statusCode == 429) {
        throw ValidationFailure(
          ActiveL10n.current.aiErrGroqRateLimit,
        );
      }
      if (res.statusCode == 404) {
        throw ValidationFailure(
          ActiveL10n.current.aiErrGroqModelUnavailable,
        );
      }
      if (res.statusCode < 200 || res.statusCode >= 300) {
        throw UnknownFailure(
          fallback: ActiveL10n.current.aiErrGroqStatus(res.statusCode),
        );
      }

      await for (final line in res
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .timeout(const Duration(seconds: 45))) {
        final trimmed = line.trim();
        if (trimmed.isEmpty || !trimmed.startsWith('data:')) continue;
        final data = trimmed.substring(5).trim();
        if (data == '[DONE]') break;

        try {
          final json = jsonDecode(data);
          if (json is! Map<String, dynamic>) continue;
          final choices = json['choices'];
          if (choices is! List || choices.isEmpty) continue;
          final delta = choices.first['delta'];
          if (delta is Map<String, dynamic>) {
            final token = delta['content'] as String?;
            if (token != null && token.isNotEmpty) {
              yield token;
            }
          }
        } catch (_) {
          // Ignore malformed SSE chunks safely.
        }
      }
    } on AppFailure {
      rethrow;
    } on SocketException {
      throw UnknownFailure(
        fallback: ActiveL10n.current.aiErrNoInternetRetry,
      );
    } on TimeoutException {
      throw UnknownFailure(
        fallback: ActiveL10n.current.aiErrGroqTimeout,
      );
    } catch (e) {
      throw AppFailure.from(e);
    } finally {
      if (shouldClose) {
        client.close(force: true);
      }
    }
  }
}
