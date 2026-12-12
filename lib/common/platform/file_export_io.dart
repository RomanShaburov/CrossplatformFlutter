import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import 'export_result.dart';

Future<ExportResult> exportFile(String name, String content) async {
  try {
    final directory =
        await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
    await directory.create(recursive: true);
    final file = File.fromUri(directory.uri.resolve(name));
    await file.writeAsString(content, flush: true);
    return ExportSaved(file.path);
  } on UnsupportedError {
    return const ExportUnsupported();
  } on MissingPluginException {
    return const ExportUnsupported();
  } catch (_) {
    return const ExportFailed();
  }
}
