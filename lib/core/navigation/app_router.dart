import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quem_te_representa/core/navigation/routes.dart';
import 'package:quem_te_representa/features/representatives/data/representatives_repository.dart';
import 'package:quem_te_representa/features/representatives/screens/favorites/favorites_screen.dart';
import 'package:quem_te_representa/app/home_shell.dart';
import 'package:quem_te_representa/features/representatives/screens/expenses/expenses_screen.dart';
import 'package:quem_te_representa/features/representatives/screens/representative_detail/representative_detail_screen.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_screen.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_viewmodel.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutes.representatives,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: ((context, state, shell) => HomeShell(shell: shell)),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.representatives,
              builder: ((context, state) =>
                  ChangeNotifierProvider<RepresentativesViewModel>(
                    create: (context) => RepresentativesViewModel(
                      context.read<RepresentativesRepository>(),
                    )..getRepresentativesList(),
                    child: const RepresentativesScreen(),
                  )),
              routes: [
                GoRoute(
                  path: AppRoutes.representativeDetails,
                  parentNavigatorKey: _rootNavigatorKey,
                  builder: ((context, state) => RepresentativeDetailScreen(
                    id: int.parse(state.pathParameters['id']!),
                  )),
                  routes: [
                    GoRoute(
                      path: AppRoutes.expenses,
                      parentNavigatorKey: _rootNavigatorKey,
                      builder: ((context, state) => ExpensesScreen(
                        id: int.parse(state.pathParameters['id']!),
                      )),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.favorites,
              builder: ((context, state) => const FavoritesScreen()),
            ),
          ],
        ),
      ],
    ),
  ],
);
