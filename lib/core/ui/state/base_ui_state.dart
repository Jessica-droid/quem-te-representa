sealed class BaseUiState<T> {
  const BaseUiState();
}

final class SuccessState<T> extends BaseUiState<T> {
  final T data;

  const SuccessState(this.data);
}

final class LoadingState<T> extends BaseUiState<T> {
  const LoadingState();
}

final class ErrorState<T> extends BaseUiState<T> {
  final String? message;

  const ErrorState({this.message});
}
