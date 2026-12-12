import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wikidata_catalog/common/platform/export_result.dart';

import '../../../domain/i_entity_repository.dart';
import '../../../domain/i_favorites_repository.dart';

class FavoritesCubit extends Cubit<List<EntityDetail>> {
  FavoritesCubit(this._repository) : super(const []) {
    _pending = _load();
  }

  final IFavoritesRepository _repository;
  late Future<void> _pending;

  Future<void> _load() async {
    final entries = await _repository.read();
    if (!isClosed) emit(List.unmodifiable(entries));
  }

  bool contains(String id) => state.any((entry) => entry.entity.id == id);

  Future<bool> toggle(EntityDetail entry) async {
    final operation = _pending.then((_) async {
      final id = entry.entity.id;
      final updated = contains(id)
          ? state.where((saved) => saved.entity.id != id).toList()
          : [...state, entry];
      await _repository.save(updated);
      if (!isClosed) emit(List.unmodifiable(updated));
    });
    _pending = operation.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    try {
      await operation;
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<ExportResult> export() async {
    await _pending;
    try {
      return await _repository.export(state);
    } catch (_) {
      return const ExportFailed();
    }
  }
}
