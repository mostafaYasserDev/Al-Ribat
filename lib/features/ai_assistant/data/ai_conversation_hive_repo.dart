import 'dart:async';
import 'dart:convert';

import 'package:al_ribat/core/errors/error_reporter.dart';
import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../domain/ai_chat_session.dart';
import '../domain/ai_message.dart';

class AiConversationHiveRepo {
  AiConversationHiveRepo(this._box);

  final Box<String> _box;

  static const _legacyHistoryKey = 'ai_chat_history_v1';
  static const _legacySessionsKey = 'ai_chat_sessions_v1';
  static const _sessionIndexKey = 'ai_chat_session_index_v2';
  static const _sessionPrefix = 'ai_chat_session_v2_';
  static const _activeSessionKey = 'ai_active_session_id_v1';
  static const int _maxStoredMessages = 60;
  static const int _maxSessions = 20;

  List<String> _readIndex() {
    final raw = _box.get(_sessionIndexKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List<dynamic>) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (e, st) {
      reportError('AiConversationHiveRepo._readIndex', e, st);
    }
    return const [];
  }

  List<AiChatSession> loadSessions() {
    final index = _readIndex();
    if (index.isNotEmpty) {
      final list = <AiChatSession>[];
      for (final id in index) {
        final raw = _box.get('$_sessionPrefix$id');
        if (raw == null || raw.isEmpty) continue;
        try {
          final decoded = jsonDecode(raw);
          if (decoded is Map<String, dynamic>) {
            list.add(AiChatSession.fromJson(decoded));
          }
        } catch (e, st) {
          reportError('AiConversationHiveRepo.loadSession($id)', e, st);
        }
      }
      if (list.isNotEmpty) {
        list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
        return list;
      }
    }

    // Migrate v1 monolithic sessions array to per-session keys.
    final rawLegacySessions = _box.get(_legacySessionsKey);
    if (rawLegacySessions != null && rawLegacySessions.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawLegacySessions);
        if (decoded is List<dynamic>) {
          final list = decoded
              .whereType<Map<String, dynamic>>()
              .map(AiChatSession.fromJson)
              .toList()
            ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
          if (list.isNotEmpty) {
            unawaited(
              saveSessions(list).then((_) {
                return _box.delete(_legacySessionsKey);
              }).catchError((Object e, StackTrace st) {
                reportError(
                    'AiConversationHiveRepo.migrateLegacySessions', e, st);
              }),
            );
            return list;
          }
        }
      } catch (e, st) {
        reportError('AiConversationHiveRepo.loadSessions', e, st);
      }
    }

    // Migrate legacy single-thread history if present.
    final legacy = loadAll();
    if (legacy.isNotEmpty) {
      final firstUser =
          legacy.where((m) => m.role == AiRole.user).firstOrNull?.content ??
              ActiveL10n.current.aiChatPreviousTitle;
      final title =
          firstUser.length > 34 ? '${firstUser.substring(0, 34)}…' : firstUser;
      return [
        AiChatSession(
          id: 'session_migrated',
          title: title,
          updatedAt: legacy.last.createdAt,
          messages: legacy,
        ),
      ];
    }

    return const [];
  }

  Future<void> saveSessions(List<AiChatSession> sessions) async {
    final sorted = List<AiChatSession>.from(sessions)
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final trimmedSessions = sorted.take(_maxSessions).map((s) {
      final msgs = s.messages.length > _maxStoredMessages
          ? s.messages.sublist(s.messages.length - _maxStoredMessages)
          : s.messages;
      return s.copyWith(messages: msgs);
    }).toList();

    final oldIndex = _readIndex().toSet();
    final newIds = trimmedSessions.map((s) => s.id).toList();
    final newIdSet = newIds.toSet();

    for (final removedId in oldIndex.difference(newIdSet)) {
      // Only delete sessions whose raw data is absent or was intentionally
      // removed; preserve unreadable entries to avoid silent data loss.
      final existingRaw = _box.get('$_sessionPrefix$removedId');
      if (existingRaw == null || existingRaw.isEmpty) {
        await _box.delete('$_sessionPrefix$removedId');
      } else {
        var parseable = false;
        try {
          final decoded = jsonDecode(existingRaw);
          if (decoded is Map<String, dynamic>) {
            AiChatSession.fromJson(decoded);
            parseable = true;
          }
        } catch (_) {}
        if (parseable) {
          await _box.delete('$_sessionPrefix$removedId');
        }
      }
    }

    final updates = <String, String>{
      _sessionIndexKey: jsonEncode(newIds),
    };
    for (final session in trimmedSessions) {
      final encoded = jsonEncode(session.toJson());
      final key = '$_sessionPrefix${session.id}';
      if (_box.get(key) != encoded) {
        updates[key] = encoded;
      }
    }
    await _box.putAll(updates);
  }

  String? getActiveSessionId() => _box.get(_activeSessionKey);

  Future<void> setActiveSessionId(String id) async {
    await _box.put(_activeSessionKey, id);
  }

  List<AiMessage> loadAll() {
    final raw = _box.get(_legacyHistoryKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List<dynamic>) {
        return decoded
            .whereType<Map<String, dynamic>>()
            .map(AiMessage.fromJson)
            .toList();
      }
    } catch (e, st) {
      reportError('AiConversationHiveRepo.loadAll', e, st);
    }
    return const [];
  }

  Future<void> saveAll(List<AiMessage> messages) async {
    final trimmed = messages.length > _maxStoredMessages
        ? messages.sublist(messages.length - _maxStoredMessages)
        : messages;
    final payload = jsonEncode(trimmed.map((m) => m.toJson()).toList());
    await _box.put(_legacyHistoryKey, payload);
  }

  Future<void> clear() async {
    for (final id in _readIndex()) {
      await _box.delete('$_sessionPrefix$id');
    }
    await _box.delete(_sessionIndexKey);
    await _box.delete(_legacySessionsKey);
    await _box.delete(_legacyHistoryKey);
  }
}
