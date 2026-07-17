import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/database/database_service.dart';
import 'package:local_auth/local_auth.dart';

@lazySingleton
class BiometricService {
  BiometricService(this.databaseService);

  final LocalAuthentication _auth = LocalAuthentication();
  final DatabaseService databaseService;

  Future<void> authenticate({
    void Function()? onAuthenticated,
    void Function(String errorMessage)? onError,
  }) async {
    final bool canAuthenticateWithBiometrics = await _auth.canCheckBiometrics;

    if (!canAuthenticateWithBiometrics) {
      onError?.call('Please setup biometrics from your device setting first');
      return;
    }

    final bool isDeviceSupported = await _auth.isDeviceSupported();

    if (!isDeviceSupported) {
      onError?.call('Device does not support biometric authentication');
      return;
    }

    try {
      final bool didAuthenticate = await _auth.authenticate(
        localizedReason: 'Please authenticate to login',
      );

      if (didAuthenticate) {
        onAuthenticated?.call();
      }
    } on LocalAuthException catch (e) {
      onError?.call(e.description ?? 'Unable to authenticate');
    }
  }

  Future<bool> checkBiometricsStatus() async {
    final status = await databaseService.checkBiometricsStatus();
    return status;
  }

  Future<void> setBiometricsStatus(bool status) async {
    await databaseService.setBiometricsStatus(status);
  }
}
