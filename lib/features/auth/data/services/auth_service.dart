import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/database/database_service.dart';

import '../../domain/entities/param/login_param.dart';

@lazySingleton
class AuthServices {
  const AuthServices(this.databaseService);
  final DatabaseService databaseService;

  Future<void> saveAccessToken(String token) async {
    await databaseService.saveAccessToken(token);
  }

  Future<String?> getAccessToken() async {
    return await databaseService.getAccessToken();
  }

  Future<void> removeAccessToken() async {
    await databaseService.removeLoginCredentials();
  }

  Future<void> saveLoginCredentials(LoginParam param) async {
    await databaseService.saveLoginCredentials(param);
  }

  Future<LoginParam> getLoginCredentials() async {
    return await databaseService.getLoginCredentials();
  }

  Future<void> removeLoginCredentials() async {
    await databaseService.removeLoginCredentials();
  }
}
