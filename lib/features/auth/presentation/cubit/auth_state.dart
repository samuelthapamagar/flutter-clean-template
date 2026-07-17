import 'package:flutter_clean_template/core/utils/enums/loading_state.dart';

class AuthState {
  final LoadingStatus loginStatus;
  final LoadingStatus logoutStatus;
  final String? errorMessage;

  const AuthState({
    required this.loginStatus,
    required this.logoutStatus,
    this.errorMessage,
  });

  factory AuthState.initial() => const AuthState(
    loginStatus: LoadingStatus.initial,
    logoutStatus: LoadingStatus.initial,
  );

  AuthState copyWith({
    LoadingStatus? loginStatus,
    LoadingStatus? biometricLoginStatus,
    LoadingStatus? signUpStatus,
    LoadingStatus? editProfileStatus,
    LoadingStatus? logoutStatus,
    String? errorMessage,
  }) => AuthState(
    loginStatus: loginStatus ?? this.loginStatus,
    logoutStatus: logoutStatus ?? this.logoutStatus,
    errorMessage: errorMessage ?? this.errorMessage,
  );
}
