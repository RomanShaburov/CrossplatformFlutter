import 'package:wikidata_catalog/features/entity/domain/i_entity_repository.dart';

sealed class EntityDetailState {
  const EntityDetailState();
}

final class EntityDetailLoading extends EntityDetailState {
  const EntityDetailLoading();
}

final class EntityDetailLoaded extends EntityDetailState {
  const EntityDetailLoaded(this.detail);

  final EntityDetail detail;
}

final class EntityDetailNotFound extends EntityDetailState {
  const EntityDetailNotFound(this.id);

  final String id;
}

final class EntityDetailFailed extends EntityDetailState {
  const EntityDetailFailed();
}
