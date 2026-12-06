// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:practice8_flutter/data/catalog_database.dart' as _i508;
import 'package:practice8_flutter/data/drift_framework_repository.dart'
    as _i372;
import 'package:practice8_flutter/di/database_module.dart' as _i279;
import 'package:practice8_flutter/models/framework_repository.dart' as _i69;
import 'package:practice8_flutter/pages/home/bloc/home_bloc.dart' as _i892;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final databaseModule = _$DatabaseModule();
    gh.lazySingleton<_i508.CatalogDatabase>(
      () => databaseModule.catalogDatabase,
      dispose: _i279.closeCatalogDatabase,
    );
    gh.lazySingleton<_i69.FrameworkRepository>(
      () => _i372.DriftFrameworkRepository(gh<_i508.CatalogDatabase>()),
    );
    gh.factory<_i892.HomeBloc>(
      () => _i892.HomeBloc(gh<_i69.FrameworkRepository>()),
    );
    return this;
  }
}

class _$DatabaseModule extends _i279.DatabaseModule {}
