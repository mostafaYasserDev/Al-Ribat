import 'package:al_ribat/core/l10n/active_l10n.dart';
import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/errors/app_failure.dart';
import '../domain/ai_local_model_spec.dart';

enum ModelDownloadStatus {
  idle,
  downloading,
  paused,
  completed,
  cancelled,
  error,
}

class ModelDownloadProgress {
  const ModelDownloadProgress({
    required this.status,
    this.receivedBytes = 0,
    this.totalBytes = 0,
    this.bytesPerSecond = 0,
    this.filePath,
    this.errorMessage,
  });

  final ModelDownloadStatus status;
  final int receivedBytes;
  final int totalBytes;
  final double bytesPerSecond;
  final String? filePath;
  final String? errorMessage;

  double get fraction =>
      totalBytes > 0 ? (receivedBytes / totalBytes).clamp(0.0, 1.0) : 0.0;
}

class ModelDownloadManager {
  ModelDownloadManager({Future<Directory> Function()? baseDirProvider})
      : _baseDirProvider = baseDirProvider ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _baseDirProvider;

  Future<Directory> _modelsDir() async {
    final base = await _baseDirProvider();
    final dir = Directory('${base.path}/ai_models');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  @visibleForTesting
  Future<bool> isValidGgufFile(File file, LocalModelSpec spec) async {
    if (!await file.exists()) return false;
    final len = await file.length();
    final minBytes = (spec.sizeMb * 0.80 * 1024 * 1024).round();
    if (len < minBytes && len < 1024) return false;
    // Verify GGUF magic header ('GGUF' = 0x47 0x47 0x55 0x46) when file is non-trivial.
    if (len >= 4) {
      final raf = await file.open();
      try {
        final header = await raf.read(4);
        if (header.length == 4 &&
            header[0] == 0x47 &&
            header[1] == 0x47 &&
            header[2] == 0x55 &&
            header[3] == 0x46) {
          return len >= minBytes;
        }
        return false;
      } finally {
        await raf.close();
      }
    }
    return false;
  }

  Future<String?> getDownloadedModelPath(LocalModelSpec spec) async {
    final dir = await _modelsDir();
    final file = File('${dir.path}/${spec.fileName}');
    if (await isValidGgufFile(file, spec)) {
      return file.path;
    }
    return null;
  }

  Future<void> deleteModel(LocalModelSpec spec) async {
    final dir = await _modelsDir();
    final file = File('${dir.path}/${spec.fileName}');
    if (await file.exists()) {
      await file.delete();
    }
    final partFile = File('${dir.path}/${spec.fileName}.part');
    if (await partFile.exists()) {
      await partFile.delete();
    }
  }

  Future<int> getPartialBytes(LocalModelSpec spec) async {
    final dir = await _modelsDir();
    final partFile = File('${dir.path}/${spec.fileName}.part');
    if (await partFile.exists()) {
      return partFile.length();
    }
    return 0;
  }

  Stream<ModelDownloadProgress> downloadModel(
    LocalModelSpec spec, {
    bool Function()? isCancelled,
    bool Function()? isPaused,
  }) async* {
    final dir = await _modelsDir();
    final targetFile = File('${dir.path}/${spec.fileName}');
    final partFile = File('${dir.path}/${spec.fileName}.part');

    var existingBytes = await partFile.exists() ? await partFile.length() : 0;
    final defaultTotal = spec.sizeMb * 1024 * 1024;

    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 20);
    IOSink? sink;

    try {
      yield ModelDownloadProgress(
        status: ModelDownloadStatus.downloading,
        receivedBytes: existingBytes,
        totalBytes: defaultTotal,
      );

      final req = await client.getUrl(Uri.parse(spec.downloadUrl));
      if (existingBytes > 0) {
        req.headers.set(HttpHeaders.rangeHeader, 'bytes=$existingBytes-');
      }
      var activeRes = await req.close();

      if (activeRes.statusCode == 416 && existingBytes > 0) {
        // Range not satisfiable; discard stale partial file and restart cleanly.
        await activeRes.drain<void>();
        await partFile.delete();
        existingBytes = 0;
        final freshReq = await client.getUrl(Uri.parse(spec.downloadUrl));
        activeRes = await freshReq.close();
      }

      if (activeRes.statusCode < 200 || activeRes.statusCode >= 300) {
        yield ModelDownloadProgress(
          status: ModelDownloadStatus.error,
          receivedBytes: existingBytes,
          totalBytes: defaultTotal,
          errorMessage: ActiveL10n.current.aiErrDlStatus(activeRes.statusCode),
        );
        return;
      }

      final isResumed = activeRes.statusCode == 206 && existingBytes > 0;
      var received = isResumed ? existingBytes : 0;
      final total = activeRes.contentLength > 0
          ? (isResumed
              ? existingBytes + activeRes.contentLength
              : activeRes.contentLength)
          : defaultTotal;
      final activeSink = partFile.openWrite(
        mode: isResumed ? FileMode.append : FileMode.write,
      );
      sink = activeSink;

      var lastEmit = DateTime.now();
      var lastBytes = received;

      await for (final chunk in activeRes.timeout(
        const Duration(seconds: 45),
      )) {
        if (isCancelled?.call() == true) {
          await activeSink.close();
          sink = null;
          if (await partFile.exists()) await partFile.delete();
          yield const ModelDownloadProgress(
            status: ModelDownloadStatus.cancelled,
          );
          return;
        }
        if (isPaused?.call() == true) {
          await activeSink.flush();
          await activeSink.close();
          sink = null;
          yield ModelDownloadProgress(
            status: ModelDownloadStatus.paused,
            receivedBytes: received,
            totalBytes: total,
          );
          return;
        }

        activeSink.add(chunk);
        received += chunk.length;

        final now = DateTime.now();
        final elapsedMs = now.difference(lastEmit).inMilliseconds;
        if (elapsedMs >= 250) {
          final speed = (received - lastBytes) / (elapsedMs / 1000.0);
          lastEmit = now;
          lastBytes = received;
          yield ModelDownloadProgress(
            status: ModelDownloadStatus.downloading,
            receivedBytes: received,
            totalBytes: total,
            bytesPerSecond: speed,
          );
        }
      }

      await activeSink.flush();
      await activeSink.close();
      sink = null;

      if (activeRes.contentLength > 0 &&
          received !=
              (isResumed
                  ? existingBytes + activeRes.contentLength
                  : activeRes.contentLength)) {
        yield ModelDownloadProgress(
          status: ModelDownloadStatus.paused,
          receivedBytes: received,
          totalBytes: total,
          errorMessage: ActiveL10n.current.aiErrDlInterrupted,
        );
        return;
      }

      if (!await isValidGgufFile(partFile, spec)) {
        if (await partFile.exists()) await partFile.delete();
        yield ModelDownloadProgress(
          status: ModelDownloadStatus.error,
          errorMessage: ActiveL10n.current.aiErrDlCorrupt,
        );
        return;
      }

      if (await targetFile.exists()) {
        await targetFile.delete();
      }
      await partFile.rename(targetFile.path);

      yield ModelDownloadProgress(
        status: ModelDownloadStatus.completed,
        receivedBytes: received,
        totalBytes: received,
        filePath: targetFile.path,
      );
    } on SocketException {
      yield ModelDownloadProgress(
        status: ModelDownloadStatus.error,
        errorMessage: ActiveL10n.current.aiErrDlNoInternet,
      );
    } catch (e) {
      final failure = AppFailure.from(e);
      yield ModelDownloadProgress(
        status: ModelDownloadStatus.error,
        errorMessage: failure.userMessage,
      );
    } finally {
      await sink?.close();
      client.close(force: true);
    }
  }
}
