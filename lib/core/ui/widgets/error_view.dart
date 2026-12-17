import 'package:material_ui/material_ui.dart';

class ErrorView extends StatelessWidget {
  final String? _message;
  final IconData? _icon;
  final void Function() _onRetryClick;

  const ErrorView({
    super.key,
    this._message,
    required this._onRetryClick,
    this._icon,
  });

  @override
  Widget build(BuildContext context) {
    const defaultMessage =
        'Tente fazer a consulta novamente, se o problema persistir tente acessar essa página novamente mais tarde.';

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.grey.shade200,
            child: Icon(
              _icon ?? Icons.error_outline_rounded,
              size: 40,
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: 12),
          Text(
            'Não foi possível carregar as informações solicitadas',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _message ?? defaultMessage,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade700,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: FilledButton(
              onPressed: _onRetryClick,
              child: const Text('Tentar novamente'),
            ),
          ),
        ],
      ),
    );
  }
}
