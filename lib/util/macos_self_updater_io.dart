import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;

typedef UpdateProgressCallback = void Function(double? progress, String status);

class MacOSSelfUpdater {
  static bool get isSupported => Platform.isMacOS && _resolveCurrentAppBundlePath() != null;

  static String? _resolveCurrentAppBundlePath() {
    if (!Platform.isMacOS) return null;
    try {
      final executable = File(Platform.resolvedExecutable);
      // <App>.app/Contents/MacOS/<Executable>
      final appDir = executable.parent.parent.parent;
      if (appDir.path.endsWith('.app') && appDir.existsSync()) {
        return appDir.path;
      }
    } catch (_) {}
    return null;
  }

  static Future<void> downloadAndInstall({
    required String zipUrl,
    required UpdateProgressCallback onProgress,
  }) async {
    final targetAppPath = _resolveCurrentAppBundlePath();
    if (targetAppPath == null) {
      throw StateError('Impossibile individuare il bundle Fladder.app in esecuzione.');
    }

    final tempDir = await Directory.systemTemp.createTemp('fladder_update_');
    final zipFile = File(p.join(tempDir.path, 'update.zip'));
    final extractDir = Directory(p.join(tempDir.path, 'extracted'));

    final client = http.Client();
    try {
      onProgress(0.0, 'Download aggiornamento...');

      final request = http.Request('GET', Uri.parse(zipUrl))
        ..headers['User-Agent'] = 'Fladder-Custom';
      final response = await client.send(request);

      if (response.statusCode != 200) {
        throw HttpException('Download fallito (HTTP ${response.statusCode}).');
      }

      final totalBytes = response.contentLength ?? 0;
      var receivedBytes = 0;
      final sink = zipFile.openWrite();
      try {
        await for (final chunk in response.stream) {
          sink.add(chunk);
          receivedBytes += chunk.length;
          if (totalBytes > 0) {
            onProgress((receivedBytes / totalBytes).clamp(0.0, 1.0), 'Download aggiornamento...');
          } else {
            onProgress(null, 'Download aggiornamento...');
          }
        }
      } finally {
        await sink.flush();
        await sink.close();
      }

      if (receivedBytes == 0) {
        throw StateError('Il file scaricato è vuoto.');
      }

      onProgress(null, 'Estrazione aggiornamento...');
      await extractDir.create(recursive: true);

      final extractResult = await Process.run(
        '/usr/bin/ditto',
        ['-x', '-k', zipFile.path, extractDir.path],
      );
      if (extractResult.exitCode != 0) {
        throw ProcessException(
          '/usr/bin/ditto',
          ['-x', '-k', zipFile.path, extractDir.path],
          'Estrazione fallita: ${extractResult.stderr}',
          extractResult.exitCode,
        );
      }

      final newAppDir = _findAppBundle(extractDir);
      if (newAppDir == null) {
        throw StateError('Fladder.app non trovato archivio scaricato.');
      }

      final infoPlist = File(p.join(newAppDir.path, 'Contents', 'Info.plist'));
      if (!infoPlist.existsSync()) {
        throw StateError('Bundle Fladder.app non valido (Info.plist mancante).');
      }

      await Process.run('/usr/bin/xattr', ['-dr', 'com.apple.quarantine', newAppDir.path]);

      onProgress(null, 'Installazione e riavvio...');

      final scriptFile = File(p.join(tempDir.path, 'apply_update.sh'));
      await scriptFile.writeAsString(_applyUpdateScript);
      await Process.run('/bin/chmod', ['+x', scriptFile.path]);

      await Process.start(
        '/bin/sh',
        [
          scriptFile.path,
          '$pid',
          newAppDir.path,
          targetAppPath,
          tempDir.path,
        ],
        mode: ProcessStartMode.detached,
      );

      // Give the detached script a moment to start, then exit cleanly so it can swap the bundle.
      await Future<void>.delayed(const Duration(milliseconds: 250));
      exit(0);
    } catch (_) {
      try {
        if (tempDir.existsSync()) {
          await tempDir.delete(recursive: true);
        }
      } catch (_) {}
      rethrow;
    } finally {
      client.close();
    }
  }

  static Directory? _findAppBundle(Directory dir) {
    for (final entity in dir.listSync(followLinks: false)) {
      if (entity is Directory && entity.path.endsWith('.app')) {
        return entity;
      }
    }
    return null;
  }

  static const String _applyUpdateScript = r'''#!/bin/sh
PID="$1"
NEW_APP="$2"
TARGET_APP="$3"
TMP_DIR="$4"

i=0
while kill -0 "$PID" 2>/dev/null && [ "$i" -lt 40 ]; do
  sleep 0.5
  i=$((i + 1))
done

BACKUP_APP="${TARGET_APP}.backup"
rm -rf "$BACKUP_APP"

if mv "$TARGET_APP" "$BACKUP_APP"; then
  if mv "$NEW_APP" "$TARGET_APP"; then
    rm -rf "$BACKUP_APP"
  else
    mv "$BACKUP_APP" "$TARGET_APP"
  fi
fi

/usr/bin/xattr -dr com.apple.quarantine "$TARGET_APP" 2>/dev/null || true
/usr/bin/open -n "$TARGET_APP"
rm -rf "$TMP_DIR"
''';
}
