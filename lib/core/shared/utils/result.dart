sealed class Result<T, E> {}

class Success<T, E> extends Result<T, E> {
  final T data;

  Success(this.data);
}

class Failure<T, E> extends Result<T, E> {
  final E error;

  Failure(this.error);
}
