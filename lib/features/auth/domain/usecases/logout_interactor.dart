import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/api_helpers/app_exception.dart';
import 'package:flutter_clean_template/core/interface/use_case.dart';
import 'package:flutter_clean_template/features/auth/domain/repositories/auth_repository.dart';
import '../../../../core/services/user_services.dart';

@lazySingleton
class LogoutInteractor implements AsyncUseCase<Either<String, dynamic>, void> {
  final AuthRepository authRepository;
  final UserServices userServices;

  LogoutInteractor({required this.authRepository, required this.userServices});

  @override
  Future<Either<String, dynamic>> call(void param) async {
    try {
      // logout implementation
      await authRepository.logout();
      await userServices.removeUser();
      return Right('Logout Success');
    } on AppException catch (e) {
      return Left(e.message);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
