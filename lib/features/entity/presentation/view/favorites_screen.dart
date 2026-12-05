import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wikidata_catalog/common/layout/catalog_layout.dart';
import 'package:wikidata_catalog/common/navigation/app_router.dart';
import 'package:wikidata_catalog/common/platform/export_result.dart';
import 'package:wikidata_catalog/l10n/app_localizations.dart';

import '../bloc/favorites/favorites_cubit.dart';
import 'widgets/entity_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final entries = context.watch<FavoritesCubit>().state;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          child: OutlinedButton.icon(
            onPressed: entries.isEmpty ? null : () => _export(context),
            icon: const Icon(Icons.download),
            label: Text(l10n.actionExportFavorites),
          ),
        ),
        Expanded(
          child: entries.isEmpty
              ? Center(child: Text(l10n.favoritesEmpty))
              : ListView.separated(
                  key: const PageStorageKey('favorites-list'),
                  padding: const EdgeInsets.all(16),
                  itemCount: entries.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    final entity = entry.entity;
                    final typeId = entity.typeId;
                    return EntityCard(
                      entity: entity,
                      typeLabel: entry.labels[typeId] ?? typeId,
                      onTap: () => AppRoutes.openFromList(
                        context,
                        entity.id,
                        CatalogSection.favorites,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _export(BuildContext context) async {
    final result = await context.read<FavoritesCubit>().export();
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context);
    final message = switch (result) {
      ExportSaved(:final path) => l10n.exportSaved(path),
      ExportDownloaded(:final name) => l10n.exportDownloaded(name),
      ExportUnsupported() => l10n.exportUnsupported,
      ExportFailed() => l10n.exportFailed,
    };
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
