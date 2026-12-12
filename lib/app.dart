import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wikidata_catalog/common/settings/settings_storage.dart';
import 'package:wikidata_catalog/features/entity/data/data_sources/i_local_entity_data_source.dart';
import 'package:wikidata_catalog/features/entity/data/data_sources/local_entity_data_source.dart';
import 'package:wikidata_catalog/features/entity/data/favorites_repository.dart';
import 'package:wikidata_catalog/features/entity/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:wikidata_catalog/common/locale/locale_cubit.dart';
import 'package:wikidata_catalog/common/navigation/app_router.dart';
import 'package:wikidata_catalog/common/network/dio_client.dart';
import 'package:wikidata_catalog/common/theme/app_theme.dart';
import 'package:wikidata_catalog/common/theme/theme_cubit.dart';
import 'package:wikidata_catalog/features/entity/data/api/entity_api.dart';
import 'package:wikidata_catalog/features/entity/data/data_sources/network_entity_data_source.dart';
import 'package:wikidata_catalog/features/entity/data/entity_repository.dart';
import 'package:wikidata_catalog/features/entity/domain/i_entity_repository.dart';
import 'package:wikidata_catalog/features/entity/domain/i_favorites_repository.dart';
import 'package:wikidata_catalog/features/entity/presentation/bloc/list/entity_list_cubit.dart';
import 'package:wikidata_catalog/l10n/app_localizations.dart';

class App extends StatelessWidget {
  const App({super.key, required this.settings});

  final SettingsStorage settings;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<Dio>(
          create: (_) => createDio(),
          dispose: (dio) => dio.close(),
        ),
        RepositoryProvider<ILocalEntityDataSource>(
          create: (_) => LocalEntityDataSource(SharedPreferencesAsync()),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (context) =>
              FavoritesRepository(context.read<ILocalEntityDataSource>()),
        ),
        RepositoryProvider<IEntityRepository>(
          create: (context) => EntityRepository(
            NetworkEntityDataSource(EntityApi(context.read<Dio>())),
            context.read<ILocalEntityDataSource>(),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                EntityListCubit(context.read<IEntityRepository>())..load(),
          ),
          BlocProvider(
            lazy: false,
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>()),
          ),
          BlocProvider(create: (_) => ThemeCubit(settings)),
          BlocProvider(create: (_) => LocaleCubit(settings)),
        ],
        child: Builder(
          builder: (context) => MaterialApp.router(
            routerConfig: AppRouter.router,
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: context.watch<ThemeCubit>().state,
            locale: context.watch<LocaleCubit>().state,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
  }
}
