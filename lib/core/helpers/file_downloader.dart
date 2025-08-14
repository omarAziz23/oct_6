import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:path_provider/path_provider.dart';

class FileDownloader {
  /// Downloads the file from [url], using [fileName] to save locally.
  static Future<String> downloadFile({
    required String url,
    required String fileName,
    void Function(int received, int total)? onProgress,
    bool hasBaseUrl = true,
    Options? options,
  }) async {
    // Determine save directory
    Directory baseDir;
    if (Platform.isAndroid) {
      baseDir = await getApplicationDocumentsDirectory();
    } else {
      baseDir = await getApplicationDocumentsDirectory();
    }
    final savedDir = baseDir.path;
    final directory = Directory(savedDir);
    if (!await directory.exists()) {
      await directory.create(recursive: true);
    }

    final dio = getIt.get<Dio>();

    // Build full download URL and local path
    final downloadUrl = 'https://elearningapi.trscorg.com/AppMedia/$url';
    // Ensure proper extension if missing
    final ext = url.contains('.') ? url.split('.').last : '';
    final safeName = ext.isNotEmpty ? '$fileName.$ext' : fileName;
    final savePath = '$savedDir/$safeName';

    // Start download
    await dio.download(
      hasBaseUrl ? downloadUrl : url,
      savePath,
      onReceiveProgress: onProgress,
      options: options,
    );

    log("File downloaded successfully to: $savePath");
    return savePath;
  }
}
