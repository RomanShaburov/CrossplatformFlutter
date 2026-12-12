import 'package:flutter/material.dart';
import 'package:wikidata_catalog/app.dart';
import 'package:wikidata_catalog/common/settings/settings_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.open();
  runApp(App(settings: settings));
}
