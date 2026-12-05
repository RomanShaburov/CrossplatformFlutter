import 'package:wikidata_catalog/common/network/load_exception.dart';

import '../domain/entity_model.dart';
import '../domain/i_entity_repository.dart';
import 'data_sources/i_entity_data_source.dart';
import 'data_sources/i_local_entity_data_source.dart';
import 'dto/stored_entity_dto.dart';
import 'mappers/entity_mapper.dart';
import 'mappers/stored_entity_mapper.dart';

final class EntityRepository implements IEntityRepository {
  const EntityRepository(this._source, this._local);
  final IEntityDataSource _source;
  final ILocalEntityDataSource _local;

  // The editorial selection from lab 2. Wikidata supplies the display data.
  static const _featuredIds = [
    'Q42',
    'Q80',
    'Q937',
    'Q7186',
    'Q935',
    'Q7259',
    'Q762',
    'Q12418',
    'Q19675',
    'Q243',
    'Q90',
    'Q142',
    'Q84',
    'Q145',
    'Q64',
    'Q183',
    'Q2',
    'Q5',
    'Q3624078',
    'Q5119',
  ];
  static const _pageSize = 8;

  @override
  Future<EntityPage> getPage({
    required String query,
    required int offset,
  }) async {
    try {
      final result = await _fetchPage(query, offset);
      await _save(
        () => _local.savePage(
          StoredPageDto(
            query: query,
            offset: offset,
            items: result.items.map((item) => item.toStored()).toList(),
            labels: result.labels,
            next: result.next,
          ),
        ),
      );
      return result;
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! LoadTimeoutException) {
        rethrow;
      }
      final cached = await _local.findPage(query, offset);
      if (cached == null) rethrow;
      final next = cached.next;
      final nextCached = next == null
          ? null
          : await _local.findPage(query, next);
      return (
        items: cached.items.map((item) => item.toModel()).toList(),
        labels: cached.labels,
        next: nextCached == null ? null : next,
        fromCache: true,
      );
    }
  }

  Future<EntityPage> _fetchPage(String query, int offset) async {
    final List<String> ids;
    final int? next;
    if (query.isEmpty) {
      ids = _featuredIds.skip(offset).take(_pageSize).toList();
      final end = offset + ids.length;
      next = end < _featuredIds.length ? end : null;
    } else {
      final results = await _source.search(query, offset, _pageSize);
      ids = results.search.map((hit) => hit.id).toList();
      next = results.next;
    }
    if (ids.isEmpty) {
      return (
        items: <EntityModel>[],
        labels: <String, String>{},
        next: next,
        fromCache: false,
      );
    }
    final response = await _source.entities(ids, 'labels|descriptions|claims');
    final items = [
      for (final id in ids)
        if (response.entities[id] case final entity?
            when entity.missing == null)
          entity.toModel(),
    ];
    final labels = await _getLabels(items.map((item) => item.typeId).nonNulls);
    return (items: items, labels: labels, next: next, fromCache: false);
  }

  @override
  Future<EntityDetail?> getEntity(String id) async {
    if (!RegExp(r'^Q[1-9]\d*$').hasMatch(id)) return null;
    try {
      final response = await _source.entities([
        id,
      ], 'labels|descriptions|aliases|claims|sitelinks');
      final entry = response.entities[id];
      if (entry == null || entry.missing != null) return null;
      final entity = entry.toModel(detail: true);
      final labels = await _getLabels([
        for (final values in entity.claims.values)
          for (final value in values)
            if (value case EntityRef(:final id)) id,
      ]);
      await _save(
        () => _local.saveDetail(StoredDetailDto(entity.toStored(), labels)),
      );
      return (entity: entity, labels: labels, fromCache: false);
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! LoadTimeoutException) {
        rethrow;
      }
      final cached =
          await _local.findDetail(id) ??
          (await _local.readFavorites())
              .where((entry) => entry.entity.id == id)
              .firstOrNull;
      if (cached == null) rethrow;
      return (
        entity: cached.entity.toModel(),
        labels: cached.labels,
        fromCache: true,
      );
    }
  }

  Future<Map<String, String>> _getLabels(Iterable<String> ids) async {
    final unique = ids.toSet().toList();
    const batchSize = 25;
    try {
      final batches = await Future.wait([
        for (var i = 0; i < unique.length; i += batchSize)
          _source.entities(unique.skip(i).take(batchSize).toList(), 'labels'),
      ]);
      return {
        for (final batch in batches)
          for (final entity in batch.entities.values)
            if (entity.missing == null) entity.id: entity.label,
      };
    } on LoadException {
      // The records are already loaded and can display their raw IDs.
      return const {};
    }
  }

  Future<void> _save(Future<void> Function() write) async {
    try {
      await write();
    } on Exception {
      // A storage failure should not hide a successful network response.
    }
  }
}
