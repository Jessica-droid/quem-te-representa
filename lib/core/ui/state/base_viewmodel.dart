import 'package:flutter/foundation.dart';
import 'package:quem_te_representa/core/ui/state/base_ui_state.dart';

abstract class BaseViewModel<T> extends ChangeNotifier {
  BaseUiState<T> _state = const LoadingState();
  bool _disposed = false;

  BaseUiState<T> get state => _state;

  @protected
  void setState(BaseUiState<T> newState) {
    if (_disposed) return;
    _state = newState;
    notifyListeners();
  }

  @protected
  void updateData(T Function(T currentData) updater) {
    final current = _state;
    if (current is SuccessState<T>) {
      setState(SuccessState(updater(current.data)));
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
