import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:wikidata_catalog/common/navigation/app_router.dart';
import 'package:wikidata_catalog/common/widgets/language_toggle_button.dart';
import 'package:wikidata_catalog/common/widgets/theme_toggle_button.dart';
import 'package:wikidata_catalog/features/entity/presentation/view/entity_list_screen.dart';
import 'package:wikidata_catalog/features/entity/presentation/view/favorites_screen.dart';
import 'package:wikidata_catalog/l10n/app_localizations.dart';

const catalogWideBreakpoint = 840;

enum CatalogSection { catalog, favorites }

class CatalogLayout extends StatelessWidget {
  const CatalogLayout({
    super.key,
    required this.section,
    required this.hasDetail,
    required this.detail,
  });

  final CatalogSection section;
  final bool hasDetail;
  final Widget detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final wide = MediaQuery.sizeOf(context).width >= catalogWideBreakpoint;
    final showList = wide || !hasDetail;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: hasDetail && !wide
            ? BackButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.section(section));
                  }
                },
              )
            : null,
        title: Text(hasDetail && !wide ? l10n.detailTitle : l10n.appTitle),
        actions: const [LanguageToggleButton(), ThemeToggleButton()],
      ),
      body: SafeArea(
        top: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final listWidth = wide ? 380.0 : constraints.maxWidth;
            return Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  width: listWidth,
                  child: Offstage(
                    offstage: !showList,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                          child: SegmentedButton<CatalogSection>(
                            showSelectedIcon: false,
                            segments: [
                              ButtonSegment(
                                value: CatalogSection.catalog,
                                label: Text(l10n.catalogSection),
                              ),
                              ButtonSegment(
                                value: CatalogSection.favorites,
                                label: Text(l10n.favoritesSection),
                              ),
                            ],
                            selected: {section},
                            onSelectionChanged: (selected) =>
                                context.go(AppRoutes.section(selected.single)),
                          ),
                        ),
                        Expanded(
                          child: IndexedStack(
                            index: section.index,
                            children: const [
                              EntityListScreen(),
                              FavoritesScreen(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (wide)
                  Positioned(
                    left: listWidth,
                    top: 0,
                    bottom: 0,
                    child: VerticalDivider(
                      width: 1,
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                Positioned.fill(
                  left: wide ? listWidth + 1 : 0,
                  child: Offstage(offstage: !wide && !hasDetail, child: detail),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
