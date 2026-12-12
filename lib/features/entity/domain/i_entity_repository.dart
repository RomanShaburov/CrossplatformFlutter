import 'entity_model.dart';

typedef EntityPage = ({
  List<EntityModel> items,
  Map<String, String> labels,
  int? next,
  bool fromCache,
});

typedef EntityDetail = ({
  EntityModel entity,
  Map<String, String> labels,
  bool fromCache,
});

abstract interface class IEntityRepository {
  Future<EntityPage> getPage({required String query, required int offset});
  Future<EntityDetail?> getEntity(String id);
}
