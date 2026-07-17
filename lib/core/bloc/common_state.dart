import 'package:equatable/equatable.dart';

abstract class CommonState extends Equatable {
  const CommonState();
}

class CommonInitialState extends CommonState {
  const CommonInitialState();
  @override
  List<Object?> get props => [];
}

class CommonLoadingState extends CommonState {
  const CommonLoadingState();
  @override
  List<Object?> get props => [];
}

class CommonErrorState extends CommonState {
  final String message;

  const CommonErrorState({required this.message});

  @override
  List<String> get props => [message];
}

class CommonSuccessState<Type> extends CommonState {
  final Type? data;

  const CommonSuccessState({required this.data});

  @override
  List<Type?> get props => [data];
}
