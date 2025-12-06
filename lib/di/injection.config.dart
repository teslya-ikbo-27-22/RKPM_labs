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
import 'package:my_first_app/bloc/home/home_bloc.dart' as _i130;
import 'package:my_first_app/cubit/theme_cubit.dart' as _i389;
import 'package:my_first_app/database/app_database.dart' as _i464;
import 'package:my_first_app/di/database_module.dart' as _i61;
import 'package:my_first_app/repository/item_repository.dart' as _i747;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final databaseModule = _$DatabaseModule();
    gh.factory<_i389.ThemeCubit>(() => _i389.ThemeCubit());
    gh.singleton<_i464.AppDatabase>(() => databaseModule.appDatabase);
    gh.factory<_i747.ItemRepository>(
      () => _i747.ItemRepository(gh<_i464.AppDatabase>()),
    );
    gh.factory<_i130.HomeBloc>(
      () => _i130.HomeBloc(gh<_i747.ItemRepository>()),
    );
    return this;
  }
}

class _$DatabaseModule extends _i61.DatabaseModule {}
