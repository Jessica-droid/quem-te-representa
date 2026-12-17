import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/ui/state/base_ui_state.dart';
import 'package:quem_te_representa/core/ui/widgets/error_view.dart';
import 'package:quem_te_representa/core/ui/widgets/loading_view.dart';

class ScreenStateHandler<T> extends StatelessWidget {
  final BaseUiState<T> _state;
  final Widget Function(T data) _successContent;
  final void Function() _onRetryClick;

  const ScreenStateHandler({
    super.key,
    required this._state,
    required this._successContent,
    required this._onRetryClick,
  });

  @override
  Widget build(BuildContext context) {
    switch (_state) {
      case SuccessState<T>():
        return _successContent(_state.data);
      case LoadingState<T>():
        return const LoadingView();
      case ErrorState<T>():
        return ErrorView(message: _state.message, onRetryClick: _onRetryClick);
    }
  }
}
