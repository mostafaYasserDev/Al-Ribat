import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Privacy-first, local-only diagnostic error log store.
///
/// Design guarantees:
/// - Disabled by default (`false`). Nothing is persisted unless the user opts in.
/// - Zero background network uploads, zero analytics, zero tracking identifiers.
/// - Stores at most [maxEntries] sanitized entries (~[maxTotalBytes] cap) inside
///   Hive `meta_box` under [storageKey].
/// - Users explicitly inspect, share (via OS share sheet / Telegram), or clear logs.
class DiagnosticLogService {
  DiagnosticLogService._();

  static const String storageKey = 'diagnostic_logs_v1';
  static const String promptShownKey = 'diagnostic_prompt_v1';
  static const String telegramChannelUrl = 'https://t.me/alribatapp_official';
  static const String appVersion = '2.3.0+5';

  static const int maxEntries = 200;
  static const int maxEntryChars = 1200;
  static const int maxTotalBytes = 128 * 1024;

  static bool _enabled = false;
  static bool _isRecording = false;

  static bool get isEnabled => _enabled;

  static void setEnabled(bool enabled) {
    _enabled = enabled;
  }

  /// Sanitizes text to strip emails, API keys/tokens, and user home directories.
  static String sanitize(String input) {
    var out = input;
    // Strip Bearer tokens & common API key formats.
    out = out.replaceAll(
      RegExp(r'Bearer\s+[A-Za-z0-9\-_\.]+', caseSensitive: false),
      'Bearer [REDACTED]',
    );
    out = out.replaceAll(
      RegExp(r'\b(gsk_|sk-|AIza)[A-Za-z0-9\-_]{10,}\b'),
      '[REDACTED_KEY]',
    );
    // Strip email addresses.
    out = out.replaceAll(
      RegExp(r'[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}'),
      '[REDACTED_EMAIL]',
    );
    // Strip Linux/macOS user home paths.
    out = out.replaceAllMapped(
      RegExp(r'/(home|Users)/[^/\s]+'),
      (m) => '/${m.group(1)}/[USER]',
    );
    if (out.length > maxEntryChars) {
      out = '${out.substring(0, maxEntryChars)}...';
    }
    return out;
  }

  /// Records an error entry only when [isEnabled] is `true` and `meta_box` is open.
  static void record(String context, Object error, [StackTrace? stack]) {
    if (!_enabled || _isRecording) return;
    if (!Hive.isBoxOpen('meta_box')) return;

    _isRecording = true;
    try {
      final box = Hive.box<String>('meta_box');
      final entries = loadEntries();
      final ts = DateTime.now().toUtc().toIso8601String();
      final stackLines =
          stack == null ? '' : stack.toString().split('\n').take(6).join('\n');
      final entry = jsonEncode({
        't': ts,
        'c': sanitize(context),
        'e': sanitize(error.toString()),
        if (stackLines.isNotEmpty) 's': sanitize(stackLines),
      });
      entries.add(entry);

      while (entries.length > maxEntries) {
        entries.removeAt(0);
      }

      var encoded = jsonEncode(entries);
      while (encoded.length > maxTotalBytes && entries.isNotEmpty) {
        entries.removeAt(0);
        encoded = jsonEncode(entries);
      }
      box.put(storageKey, encoded);
    } catch (_) {
      // Never recurse or crash while logging an error.
    } finally {
      _isRecording = false;
    }
  }

  /// Loads raw JSON-encoded log entry strings (oldest first).
  static List<String> loadEntries() {
    if (!Hive.isBoxOpen('meta_box')) return <String>[];
    final raw = Hive.box<String>('meta_box').get(storageKey);
    if (raw == null || raw.isEmpty) return <String>[];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return <String>[];
      return decoded.whereType<String>().toList(growable: true);
    } catch (_) {
      return <String>[];
    }
  }

  static int entryCount() => loadEntries().length;

  /// Clears all locally stored diagnostic logs.
  static Future<void> clear() async {
    if (!Hive.isBoxOpen('meta_box')) return;
    await Hive.box<String>('meta_box').delete(storageKey);
  }

  /// Builds a human-readable, privacy-safe `.txt` export string.
  static String buildExportText() {
    final entries = loadEntries();
    final buf = StringBuffer()
      ..writeln('Al-Ribat Diagnostic Error Log')
      ..writeln('Version: $appVersion')
      ..writeln('Platform: ${kIsWeb ? 'web' : Platform.operatingSystem}')
      ..writeln('Entries: ${entries.length}')
      ..writeln('Exported (UTC): ${DateTime.now().toUtc().toIso8601String()}')
      ..writeln('---');

    for (final raw in entries) {
      try {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        buf
          ..writeln('[${map['t']}] (${map['c']})')
          ..writeln(map['e']);
        final s = map['s'];
        if (s is String && s.isNotEmpty) {
          buf.writeln(s);
        }
        buf.writeln('---');
      } catch (_) {
        buf.writeln(raw);
      }
    }
    return buf.toString();
  }

  /// Exports sanitized logs to a temporary `.txt` file and opens the OS share sheet.
  static Future<bool> shareLogs() async {
    final text = buildExportText();
    final name =
        'al_ribat_diagnostics_${DateTime.now().millisecondsSinceEpoch}.txt';
    try {
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/$name');
      await file.writeAsString(text, flush: true);
      final result = await Share.shareXFiles([XFile(file.path)], subject: name);
      return result.status == ShareResultStatus.success;
    } catch (_) {
      await Share.share(text, subject: name);
      return true;
    }
  }
}
