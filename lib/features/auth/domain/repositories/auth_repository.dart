import 'package:flutter_clean_template/features/auth/domain/entities/param/login_param.dart';

import '../entities/auth_token/auth_token.dart';

abstract class AuthRepository {
  Future<AuthToken> login(LoginParam param);
  Future logout();
}
