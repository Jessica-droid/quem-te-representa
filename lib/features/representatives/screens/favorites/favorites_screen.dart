import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/navigation/routes.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Lista de favoritos'),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: ElevatedButton(
                onPressed: () => context.go(AppRoutes.representatives),
                child: const Text('Buscar deputados'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
