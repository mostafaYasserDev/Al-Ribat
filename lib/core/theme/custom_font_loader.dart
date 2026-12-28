import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

/// Loads user-provided `.ttf` / `.otf` fonts dynamically into Flutter's engine
/// under the stable family name [familyName].
abstract final class CustomFontLoader {
  static const String familyName = 'CustomUserFont';
  static const int maxFileSizeBytes = 15 * 1024 * 1024; // 15 MB

  static String? _loadedPath;

  static bool get isLoaded => _loadedPath != null;

  static String? get loadedPath => _loadedPath;

  /// Copies [sourcePath] into the app's persistent `fonts/` directory and
  /// registers it with Flutter's [FontLoader].
  ///
  /// Returns `(savedPath, displayName)` on success or throws [FormatException].
  static Future<({String path, String displayName})> importAndLoad(
    String sourcePath,
  ) async {
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw const FormatException('ملف الخط غير موجود.');
    }

    final lower = sourcePath.toLowerCase();
    final isSupported = lower.endsWith('.ttf') || lower.endsWith('.otf');
    if (!isSupported) {
      throw const FormatException('يدعم التطبيق ملفات TTF وOTF فقط.');
    }

    final length = await source.length();
    if (length <= 0 || length > maxFileSizeBytes) {
      throw const FormatException('حجم ملف الخط غير مناسب (الحد الأقصى 15MB).');
    }

    final docsDir = await getApplicationDocumentsDirectory();
    final fontsDir = Directory('${docsDir.path}/fonts');
    if (!await fontsDir.exists()) {
      await fontsDir.create(recursive: true);
    }

    final ext = lower.endsWith('.otf') ? '.otf' : '.ttf';
    final rawName = source.uri.pathSegments.isNotEmpty
        ? source.uri.pathSegments.last
        : 'خط مخصص$ext';
    final displayName =
        rawName.replaceAll(RegExp(r'\.(ttf|otf)$', caseSensitive: false), '');
    final targetPath =
        '${fontsDir.path}/custom_${DateTime.now().millisecondsSinceEpoch}$ext';

    final bytes = await source.readAsBytes();
    await File(targetPath).writeAsBytes(bytes, flush: true);
    await _registerBytes(bytes, targetPath);

    // Clean up older imported font files so storage doesn't grow unbounded.
    try {
      await for (final entity in fontsDir.list()) {
        if (entity is File && entity.path != targetPath) {
          final name = entity.uri.pathSegments.last;
          if (name.startsWith('custom_')) {
            await entity.delete();
          }
        }
      }
    } catch (_) {}

    return (path: targetPath, displayName: displayName);
  }

  /// Ensures a previously saved custom font at [path] is registered in memory.
  /// Returns `true` if loaded successfully, `false` otherwise.
  static Future<bool> ensureLoaded(String? path) async {
    if (path == null || path.trim().isEmpty) return false;
    if (_loadedPath == path) return true;
    try {
      final file = File(path);
      if (!await file.exists()) return false;
      final bytes = await file.readAsBytes();
      await _registerBytes(bytes, path);
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> _registerBytes(Uint8List bytes, String path) async {
    final loader = FontLoader(familyName);
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
    await loader.load();
    _loadedPath = path;
  }
}
