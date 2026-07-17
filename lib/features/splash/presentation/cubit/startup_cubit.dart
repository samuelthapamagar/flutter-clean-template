import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_template/core/interface/use_case.dart';
import 'package:flutter_clean_template/core/utils/enums/loading_state.dart';
import 'package:flutter_clean_template/features/splash/domain/usecases/fetch_start_up_data.dart';
import 'package:flutter_clean_template/features/splash/presentation/cubit/startup_state.dart';

class StartUpCubit extends Cubit<StartupState> {
  final FetchStartupDataInteractor interactor;

  StartUpCubit({required this.interactor}) : super(StartupState.initial());

  Future<void> fetchData() async {
    final data = await interactor(NoParam());
    emit(StartupState(status: LoadingStatus.success, data: data));
  }
}
