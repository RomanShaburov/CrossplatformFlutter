import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._settings) : super(_settings.locale);

  final SettingsStorage _settings;

  Future<void> toggle() async {
    final locale = state.languageCode == 'ru'
        ? const Locale('en')
        : const Locale('ru');
    emit(locale);
    try {
      await _settings.saveLocale(locale);
    } catch (error, stack) {
      if (!isClosed) addError(error, stack);
    }
  }
}
