typedef UpdateProgressCallback = void Function(double? progress, String status);

class MacOSSelfUpdater {
  static bool get isSupported => false;

  static Future<void> downloadAndInstall({
    required String zipUrl,
    required UpdateProgressCallback onProgress,
  }) async {
    throw UnsupportedError('Self-update is only supported on macOS.');
  }
}
