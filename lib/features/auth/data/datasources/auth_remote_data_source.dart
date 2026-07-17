import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/utils/app_imports.dart';
import 'package:flutter_clean_template/features/auth/data/models/auth_token_model/auth_token_model.dart';
import '../../domain/entities/param/login_param.dart';

abstract class AuthRemoteDataSource {
  Future<AuthTokenModel> login(LoginParam param);
  Future logout();
}

@LazySingleton(as: AuthRemoteDataSource)
class UserRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<AuthTokenModel> login(LoginParam param) async {
    final response = await ApiHelper.post(
      ApiConstants.login,
      body: {
        "accountNumber": param.email,
        "password": param.password,
        "phone": param.email,
      },
    );

    return AuthTokenModel.fromJson(
      response.data['data'] as Map<String, dynamic>,
    );
  }

  @override
  Future<dynamic> logout() async {
    await getIt<DatabaseService>().removeAccessToken();

    // getIt<HoldingsCubit>().reset();
    // getIt<PositionsCubit>().reset();
    // getIt<PortfolioSummaryCubit>().reset();
    // getIt<WatchlistCubit>().reset();
    // getIt<MarketStocksCubit>().reset();
    // getIt<ProfileCubit>().reset();
    // await Future.delayed(Duration(milliseconds: 50));
    // return null;
  }
}
