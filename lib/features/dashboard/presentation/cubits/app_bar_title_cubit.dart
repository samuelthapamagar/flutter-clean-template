import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AppBarTitleCubit extends Cubit<String> {
  AppBarTitleCubit() : super('');

  void changeTitle(String title) {
    emit(title);
  }

  void reset() {
    emit('');
  }
}
