import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../settings/settings_storage.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._settings) : super(_settings.theme);

  final SettingsStorage _settings;

  Future<void> toggle() async {
    final mode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    emit(mode);
    try {
      await _settings.saveTheme(mode);
    } catch (error, stack) {
      if (!isClosed) addError(error, stack);
    }
  }
}
