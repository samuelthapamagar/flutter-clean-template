import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/services/biometric_service.dart';
import 'package:flutter_clean_template/core/services/user_services.dart';
import 'package:flutter_clean_template/core/utils/app_imports.dart';
import 'package:flutter_clean_template/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_clean_template/features/auth/data/models/auth_token_model/auth_token_model.dart';
import 'package:flutter_clean_template/features/auth/data/services/auth_service.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/param/login_param.dart';
import 'package:flutter_clean_template/features/auth/domain/repositories/auth_repository.dart';

import '../../domain/entities/auth_token/auth_token.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final UserServices userServices;
  final AuthServices authServices;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.userServices,
    required this.authServices,
  });

  @override
  Future<AuthToken> login(LoginParam param) async {
    final previousAccessToken = await authServices.getAccessToken() ?? '';

    final model = await remoteDataSource.login(param);

    //save for biometric login
    await authServices.saveLoginCredentials(param);

    final newAccessToken = model.accessToken;
    if (previousAccessToken != newAccessToken) {
      getIt<BiometricService>().setBiometricsStatus(false);
    }

    await authServices.saveAccessToken(newAccessToken);
    return model.toEntity();
  }

  @override
  Future<dynamic> logout() async {
    await authServices.removeAccessToken();
    return await remoteDataSource.logout();
  }
}
