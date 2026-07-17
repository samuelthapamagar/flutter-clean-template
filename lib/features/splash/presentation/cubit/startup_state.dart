import 'package:flutter_clean_template/core/utils/enums/loading_state.dart';
import 'package:flutter_clean_template/features/splash/domain/entities/start_up_data_entity.dart';

class StartupState {
  final LoadingStatus status;
  final StartUpDataEntity? data;

  const StartupState({required this.status, this.data});

  factory StartupState.initial() =>
      const StartupState(status: LoadingStatus.loading);
}
