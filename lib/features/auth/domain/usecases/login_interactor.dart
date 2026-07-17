import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/api_helpers/app_exception.dart';
import 'package:flutter_clean_template/core/interface/use_case.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/auth_token/auth_token.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/param/login_param.dart';
import 'package:flutter_clean_template/features/auth/domain/repositories/auth_repository.dart';

@lazySingleton
class LoginInteractor
    implements AsyncUseCase<Either<String, AuthToken>, LoginParam> {
  final AuthRepository authRepository;

  LoginInteractor({required this.authRepository});

  @override
  Future<Either<String, AuthToken>> call(LoginParam param) async {
    try {
      final data = await authRepository.login(param);
      return Right(data);
    } on AppException catch (e) {
      return Left(e.message);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
