abstract class AsyncUseCase<T, Param> {
  Future<T> call(Param param);
}

abstract class UseCase<T, Param> {
  T call(Param param);
}

class NoParam {}
