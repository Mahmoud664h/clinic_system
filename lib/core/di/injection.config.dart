// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:clinic_system/features/auth/data/datasources/auth_remote_data_source.dart'
    as _i288;
import 'package:clinic_system/features/auth/data/repositories/auth_repository_impl.dart'
    as _i525;
import 'package:clinic_system/features/auth/domain/repositories/auth_repository.dart'
    as _i634;
import 'package:clinic_system/features/auth/domain/usecases/login_usecase.dart'
    as _i208;
import 'package:clinic_system/features/auth/presentation/cubit/login_cubit.dart'
    as _i451;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i288.AuthRemoteDataSource>(
      () => _i288.AuthRemoteDataSource(),
    );
    gh.lazySingleton<_i634.AuthRepository>(
      () => _i525.AuthRepositoryImpl(gh<_i288.AuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i208.LoginUseCase>(
      () => _i208.LoginUseCase(gh<_i634.AuthRepository>()),
    );
    gh.factory<_i451.LoginCubit>(
      () => _i451.LoginCubit(gh<_i208.LoginUseCase>()),
    );
    return this;
  }
}
