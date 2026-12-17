import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quem_te_representa/core/navigation/app_router.dart';
import 'package:quem_te_representa/core/network/api_client.dart';
import 'package:quem_te_representa/core/theme/app_theme.dart' as app_theme;
import 'package:quem_te_representa/features/representatives/data/representatives_api.dart';
import 'package:quem_te_representa/features/representatives/data/representatives_repository.dart';

void main() => runApp(const QuemTeRepresenta());

class QuemTeRepresenta extends StatelessWidget {
  const QuemTeRepresenta({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<Dio>(create: (_) => ApiClient.dio),
        Provider<RepresentativesApi>(
          create: (context) => RepresentativesApi(context.read<Dio>()),
        ),
        Provider<RepresentativesRepository>(
          create: (context) =>
              RepresentativesRepositoryImpl(context.read<RepresentativesApi>()),
        ),
      ],
      child: MaterialApp.router(
        title: "Quem te Representa",
        theme: app_theme.light,
        themeMode: ThemeMode.light,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
