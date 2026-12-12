import 'dart:convert';

import 'package:wikidata_catalog/common/platform/export_result.dart';
import 'package:wikidata_catalog/common/platform/file_export.dart';

import '../domain/i_entity_repository.dart';
import '../domain/i_favorites_repository.dart';
import 'data_sources/i_local_entity_data_source.dart';
import 'dto/stored_entity_dto.dart';
import 'mappers/stored_entity_mapper.dart';

final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);
  final ILocalEntityDataSource _local;

  @override
  Future<List<EntityDetail>> read() async => [
    for (final entry in await _local.readFavorites())
      (entity: entry.entity.toModel(), labels: entry.labels, fromCache: true),
  ];

  @override
  Future<void> save(List<EntityDetail> entries) =>
      _local.writeFavorites(entries.map(_stored).toList());

  @override
  Future<ExportResult> export(List<EntityDetail> entries) => exportFile(
    'wikidata-favorites.json',
    const JsonEncoder.withIndent('  ')
        .convert(entries.map((entry) => _stored(entry).toJson()).toList()),
  );

  StoredDetailDto _stored(EntityDetail entry) =>
      StoredDetailDto(entry.entity.toStored(), entry.labels);
}
