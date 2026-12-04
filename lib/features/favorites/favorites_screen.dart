import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/navigation/routes.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Lista de favoritos'),
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: ElevatedButton(
            onPressed: () => context.go(AppRoutes.representatives),
            child: Text('Buscar deputados'),
          ),
        ),
      ],
    );
  }
}
