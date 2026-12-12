import '../dto/stored_entity_dto.dart';

abstract interface class ILocalEntityDataSource {
  Future<StoredPageDto?> findPage(String query, int offset);
  Future<void> savePage(StoredPageDto page);
  Future<StoredDetailDto?> findDetail(String id);
  Future<void> saveDetail(StoredDetailDto detail);
  Future<List<StoredDetailDto>> readFavorites();
  Future<void> writeFavorites(List<StoredDetailDto> favorites);
}
