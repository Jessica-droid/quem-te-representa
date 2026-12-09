import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/navigation/app_router.dart';
import 'package:quem_te_representa/core/theme/app_theme.dart' as app_theme;

void main() => runApp(const QuemTeRepresenta());

class QuemTeRepresenta extends StatelessWidget {
  const QuemTeRepresenta({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Quem te Representa",
      theme: app_theme.light,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
