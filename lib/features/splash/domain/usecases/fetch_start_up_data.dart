import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/database/database_service.dart';
import 'package:flutter_clean_template/core/interface/use_case.dart';
import 'package:flutter_clean_template/core/services/user_services.dart';
import 'package:flutter_clean_template/features/auth/data/services/auth_service.dart';
import 'package:flutter_clean_template/features/splash/domain/entities/start_up_data_entity.dart';

@lazySingleton
class FetchStartupDataInteractor
    extends AsyncUseCase<StartUpDataEntity, NoParam> {
  final UserServices userServices;
  final AuthServices authServices;

  FetchStartupDataInteractor({
    required this.userServices,
    required this.authServices,
  });

  @override
  Future<StartUpDataEntity> call(NoParam param) async {
    await userServices.initialize();
    final accessToken = await authServices.getAccessToken();

    //also check user data is available also or not, userServices.user.value != null
    return StartUpDataEntity(isLoggedIn: accessToken != null);
  }
}
