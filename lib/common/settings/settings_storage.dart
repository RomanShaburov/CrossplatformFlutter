import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class SettingsStorage {
  SettingsStorage._(this._preferences);

  static const _themeKey = 'catalog.theme';
  static const _languageKey = 'catalog.language';
  final SharedPreferencesWithCache _preferences;

  static Future<SettingsStorage> open() async => SettingsStorage._(
    await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {_themeKey, _languageKey},
      ),
    ),
  );

  ThemeMode get theme =>
      _preferences.get(_themeKey) == 'dark' ? ThemeMode.dark : ThemeMode.light;

  Locale get locale =>
      Locale(_preferences.get(_languageKey) == 'en' ? 'en' : 'ru');

  Future<void> saveTheme(ThemeMode mode) =>
      _preferences.setString(_themeKey, mode.name);

  Future<void> saveLocale(Locale locale) =>
      _preferences.setString(_languageKey, locale.languageCode);
}
