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

import '../core/api_helpers/api_helper.dart' as _i865;
import '../core/database/database_service.dart' as _i464;
import '../core/services/biometric_service.dart' as _i379;
import '../core/services/user_services.dart' as _i820;
import '../features/auth/data/datasources/auth_remote_data_source.dart'
    as _i719;
import '../features/auth/data/repositories/auth_repository_impl.dart' as _i570;
import '../features/auth/data/services/auth_service.dart' as _i315;
import '../features/auth/domain/repositories/auth_repository.dart' as _i869;
import '../features/auth/domain/usecases/login_interactor.dart' as _i404;
import '../features/auth/domain/usecases/logout_interactor.dart' as _i932;
import '../features/auth/presentation/cubit/auth_cubit.dart' as _i70;
import '../features/dashboard/presentation/cubits/app_bar_title_cubit.dart'
    as _i1043;
import '../features/dashboard/presentation/cubits/nav_bar_cubit.dart' as _i569;
import '../features/home/data/datasources/portfolio_remote_data_source.dart'
    as _i70;
import '../features/home/data/repositories/portfolio_repository_impl.dart'
    as _i599;
import '../features/home/domain/repositories/portfolio_repository.dart'
    as _i436;
import '../features/splash/domain/usecases/fetch_start_up_data.dart' as _i657;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i865.ApiHelper>(() => _i865.ApiHelper());
    gh.lazySingleton<_i464.DatabaseService>(() => _i464.DatabaseService());
    gh.lazySingleton<_i1043.AppBarTitleCubit>(() => _i1043.AppBarTitleCubit());
    gh.lazySingleton<_i569.NavBarCubit>(() => _i569.NavBarCubit());
    gh.lazySingleton<_i379.BiometricService>(
      () => _i379.BiometricService(gh<_i464.DatabaseService>()),
    );
    gh.lazySingleton<_i315.AuthServices>(
      () => _i315.AuthServices(gh<_i464.DatabaseService>()),
    );
    gh.lazySingleton<_i70.PortfolioRemoteDataSource>(
      () => _i70.PortfolioRemoteDataSourceImpl(),
    );
    gh.lazySingleton<_i436.PortfolioRepository>(
      () => _i599.PortfolioRepositoryImpl(
        remoteDataSource: gh<_i70.PortfolioRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i719.AuthRemoteDataSource>(
      () => _i719.UserRemoteDataSourceImpl(),
    );
    gh.lazySingleton<_i820.UserServices>(
      () => _i820.UserServices(databaseService: gh<_i464.DatabaseService>()),
    );
    gh.lazySingleton<_i657.FetchStartupDataInteractor>(
      () => _i657.FetchStartupDataInteractor(
        userServices: gh<_i820.UserServices>(),
        authServices: gh<_i315.AuthServices>(),
      ),
    );
    gh.lazySingleton<_i869.AuthRepository>(
      () => _i570.AuthRepositoryImpl(
        remoteDataSource: gh<_i719.AuthRemoteDataSource>(),
        userServices: gh<_i820.UserServices>(),
        authServices: gh<_i315.AuthServices>(),
      ),
    );
    gh.lazySingleton<_i932.LogoutInteractor>(
      () => _i932.LogoutInteractor(
        authRepository: gh<_i869.AuthRepository>(),
        userServices: gh<_i820.UserServices>(),
      ),
    );
    gh.lazySingleton<_i404.LoginInteractor>(
      () => _i404.LoginInteractor(authRepository: gh<_i869.AuthRepository>()),
    );
    gh.lazySingleton<_i70.AuthCubit>(
      () => _i70.AuthCubit(
        loginInteractor: gh<_i404.LoginInteractor>(),
        logoutInteractor: gh<_i932.LogoutInteractor>(),
      ),
    );
    return this;
  }
}
