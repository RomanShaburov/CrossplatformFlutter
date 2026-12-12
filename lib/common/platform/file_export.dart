import 'export_result.dart';
import 'file_export_io.dart'
    if (dart.library.js_interop) 'file_export_web.dart'
    as platform;

Future<ExportResult> exportFile(String name, String content) =>
    platform.exportFile(name, content);
