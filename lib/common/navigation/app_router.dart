import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wikidata_catalog/common/layout/catalog_layout.dart';
import 'package:wikidata_catalog/common/widgets/app_scaffold.dart';
import 'package:wikidata_catalog/features/entity/presentation/view/entity_detail_screen.dart';
import 'package:wikidata_catalog/l10n/app_localizations.dart';

abstract final class AppRoutes {
  static const list = '/';
  static const favorites = '/favorites';

  static String section(CatalogSection value) =>
      value == CatalogSection.catalog ? list : favorites;

  static CatalogSection sectionFor(String path) => path.startsWith(favorites)
      ? CatalogSection.favorites
      : CatalogSection.catalog;

  static String detail(
    String id, {
    CatalogSection section = CatalogSection.catalog,
  }) => '${section == CatalogSection.favorites ? favorites : ''}/entity/$id';

  static void openFromList(
    BuildContext context,
    String id,
    CatalogSection section,
  ) {
    final location = detail(id, section: section);
    if (MediaQuery.sizeOf(context).width >= catalogWideBreakpoint) {
      context.go(location);
    } else {
      context.push(location);
    }
  }

  static void openRelated(BuildContext context, String id) {
    final currentSection = sectionFor(GoRouterState.of(context).uri.path);
    context.push(detail(id, section: currentSection));
  }
}

abstract final class AppRouter {
  static final GoRouter router = _create();

  static GoRouter _create() {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    return GoRouter(
      initialLocation: AppRoutes.list,
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            final path = state.uri.path;
            return CatalogLayout(
              section: AppRoutes.sectionFor(path),
              hasDetail: path.contains('/entity/'),
              detail: child,
            );
          },
          routes: [
            for (final section in CatalogSection.values)
              GoRoute(
                path: AppRoutes.section(section),
                builder: (context, state) => Center(
                  child: Text(AppLocalizations.of(context).selectEntity),
                ),
                routes: [
                  GoRoute(
                    path: 'entity/:id',
                    builder: (context, state) {
                      final id = state.pathParameters['id']!;
                      return EntityDetailScreen(key: ValueKey(id), id: id);
                    },
                  ),
                ],
              ),
          ],
        ),
      ],
      errorBuilder: (context, state) => const _NotFoundScreen(),
    );
  }
}

class _NotFoundScreen extends StatelessWidget {
  const _NotFoundScreen();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.appTitle,
      body: Center(child: Text(l10n.pageNotFound)),
    );
  }
}
