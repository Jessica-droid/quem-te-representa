import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/navigation/routes.dart';

class RepresentativeDetailScreen extends StatelessWidget {
  const RepresentativeDetailScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes do representante')),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text('Detalhes do representante'),
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: ElevatedButton(
                // TODO: remove hardcoded ID after setup backend services
                onPressed: () => context.go(AppRoutes.expensesPath(id: 204379)),
                child: const Text('Abrir relatório de gastos'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
