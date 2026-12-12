import 'package:wikidata_catalog/common/platform/export_result.dart';

import 'i_entity_repository.dart';

abstract interface class IFavoritesRepository {
  Future<List<EntityDetail>> read();
  Future<void> save(List<EntityDetail> entries);
  Future<ExportResult> export(List<EntityDetail> entries);
}
