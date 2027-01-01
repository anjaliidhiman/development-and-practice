abstract class TaskUseCase<T, P> {
  Future<T> call(P params);
}

class NoParams {}
