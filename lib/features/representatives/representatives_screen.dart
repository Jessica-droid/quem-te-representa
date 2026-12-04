import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/navigation/routes.dart';

class RepresentativesScreen extends StatelessWidget {
  const RepresentativesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('Lista de deputados'),
        Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: ElevatedButton(
            onPressed: () =>
                // TODO: remove hardcoded ID after setup backend services
                context.push(AppRoutes.representativeDetailPath(id: 204379)),
            child: Text('Abrir Detalhes'),
          ),
        ),
      ],
    );
  }
}
