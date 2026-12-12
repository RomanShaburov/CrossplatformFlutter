import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'export_result.dart';

Future<ExportResult> exportFile(String name, String content) async {
  String? url;
  web.HTMLAnchorElement? anchor;
  try {
    final body = web.document.body;
    if (body == null) return const ExportUnsupported();
    final blob = web.Blob(
      <JSAny>[content.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
    );
    url = web.URL.createObjectURL(blob);
    anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = name
      ..style.display = 'none';
    body.appendChild(anchor);
    anchor.click();
    return ExportDownloaded(name);
  } catch (_) {
    return const ExportFailed();
  } finally {
    anchor?.remove();
    if (url != null) {
      final objectUrl = url;
      Future<void>.delayed(const Duration(seconds: 1), () {
        web.URL.revokeObjectURL(objectUrl);
      });
    }
  }
}
