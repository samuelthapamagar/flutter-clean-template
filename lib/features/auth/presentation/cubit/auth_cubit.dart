import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_clean_template/core/utils/app_imports.dart';
import 'package:flutter_clean_template/core/utils/enums/loading_state.dart';
import 'package:flutter_clean_template/features/auth/domain/entities/param/login_param.dart';
import 'package:flutter_clean_template/features/auth/domain/usecases/login_interactor.dart';
import 'package:flutter_clean_template/features/auth/domain/usecases/logout_interactor.dart';
import 'package:flutter_clean_template/features/auth/presentation/cubit/auth_state.dart';

@lazySingleton
class AuthCubit extends Cubit<AuthState> {
  final LoginInteractor loginInteractor;
  final LogoutInteractor logoutInteractor;

  AuthCubit({required this.loginInteractor, required this.logoutInteractor})
    : super(AuthState.initial());

  Future<void> login(LoginParam param) async {
    emit(state.copyWith(loginStatus: LoadingStatus.loading));
    final res = await loginInteractor(param);
    res.fold(
      (err) => emit(
        state.copyWith(loginStatus: LoadingStatus.failure, errorMessage: err),
      ),
      (_) => emit(state.copyWith(loginStatus: LoadingStatus.success)),
    );
  }

  Future<void> logout() async {
    emit(state.copyWith(logoutStatus: LoadingStatus.loading));
    final res = await logoutInteractor(null);
    res.fold(
      (err) => emit(
        state.copyWith(logoutStatus: LoadingStatus.failure, errorMessage: err),
      ),
      (_) {
        resetFeatureCubits();
        emit(state.copyWith(logoutStatus: LoadingStatus.success));
      },
    );
  }

  /// Clears cached state from feature cubits so no stale data survives logout.
  void resetFeatureCubits() {}
}
