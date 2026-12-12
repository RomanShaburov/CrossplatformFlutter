import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../dto/stored_entity_dto.dart';
import 'i_local_entity_data_source.dart';

final class LocalEntityDataSource implements ILocalEntityDataSource {
  LocalEntityDataSource(this._preferences);

  static const _pagesKey = 'catalog.pages';
  static const _detailsKey = 'catalog.details';
  static const _favoritesKey = 'catalog.favorites';
  final SharedPreferencesAsync _preferences;
  Future<void> _writes = Future.value();

  @override
  Future<StoredPageDto?> findPage(String query, int offset) async {
    final pages = await _read(_pagesKey, StoredPageDto.fromJson);
    return pages
        .where((page) => page.query == query && page.offset == offset)
        .firstOrNull;
  }

  @override
  Future<void> savePage(StoredPageDto page) => _enqueue(() async {
    final pages = await _read(_pagesKey, StoredPageDto.fromJson);
    await _write(_pagesKey, [
      for (final saved in pages)
        if (saved.query != page.query || saved.offset != page.offset)
          saved.toJson(),
      page.toJson(),
    ]);
  });

  @override
  Future<StoredDetailDto?> findDetail(String id) async {
    final details = await _read(_detailsKey, StoredDetailDto.fromJson);
    return details.where((detail) => detail.entity.id == id).firstOrNull;
  }

  @override
  Future<void> saveDetail(StoredDetailDto detail) => _enqueue(() async {
    final details = await _read(_detailsKey, StoredDetailDto.fromJson);
    await _write(_detailsKey, [
      for (final saved in details)
        if (saved.entity.id != detail.entity.id) saved.toJson(),
      detail.toJson(),
    ]);
  });

  @override
  Future<List<StoredDetailDto>> readFavorites() =>
      _read(_favoritesKey, StoredDetailDto.fromJson);

  @override
  Future<void> writeFavorites(List<StoredDetailDto> favorites) => _enqueue(
    () => _write(
      _favoritesKey,
      favorites.map((entry) => entry.toJson()).toList(),
    ),
  );

  Future<List<T>> _read<T>(
    String key,
    T Function(Map<String, dynamic>) read,
  ) async {
    try {
      final stored = await _preferences.getString(key);
      if (stored == null) return [];
      final rows = jsonDecode(stored) as List<Object?>;
      return rows.map((row) => read(row as Map<String, dynamic>)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _write(String key, List<Map<String, dynamic>> rows) =>
      _preferences.setString(key, jsonEncode(rows));

  Future<void> _enqueue(Future<void> Function() write) {
    final result = _writes.then((_) => write());
    _writes = result.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return result;
  }
}
