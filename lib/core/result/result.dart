abstract class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T data;

  const Success({required this.data});
}

class Failure<T> extends Result<T> {
  final String errorMessage;
  final int? statusCode;

  const Failure({required this.errorMessage, this.statusCode});
}
