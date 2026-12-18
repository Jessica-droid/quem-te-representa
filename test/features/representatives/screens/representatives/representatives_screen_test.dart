import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quem_te_representa/core/ui/widgets/views/error_view.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_screen.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_viewmodel.dart';
import 'package:quem_te_representa/features/representatives/widgets/representatives_list_item.dart';
import 'package:quem_te_representa/features/representatives/widgets/skeletons/representatives_loading_skeleton_view.dart';

import '../../data/fake_representatives_repository.dart';
import '../../models/fake_representative.dart';

void main() {
  late FakeRepresentativesRepository repository;
  late RepresentativesViewModel viewModel;

  setUp(() {
    repository = FakeRepresentativesRepository();
    viewModel = RepresentativesViewModel(repository);
  });

  Future<void> pumpScreen(WidgetTester tester) => tester.pumpWidget(
    MaterialApp(
      home: ChangeNotifierProvider(
        create: (_) => viewModel,
        child: RepresentativesScreen(),
      ),
    ),
  );

  testWidgets('Show custom loading before success content', (tester) async {
    repository.resultCompleter = Completer<List<Representative>>();

    await pumpScreen(tester);

    final result = viewModel.getRepresentativesList();
    await tester.pump();

    expect(find.byType(RepresentativesLoadingSkeletonView), findsOneWidget);

    repository.resultCompleter!.complete([fakeRepresentative]);
    await result;
    await tester.pump();

    expect(find.byType(RepresentativesSuccessContent), findsOneWidget);
    expect(find.byType(RepresentativesListItem), findsOneWidget);
  });

  testWidgets('Show error view after request failure', (tester) async {
    repository.resultCompleter = Completer<List<Representative>>();

    await pumpScreen(tester);

    final result = viewModel.getRepresentativesList();
    await tester.pump();

    expect(find.byType(RepresentativesLoadingSkeletonView), findsOneWidget);
    repository.resultCompleter!.completeError(
      Exception('Error during request'),
    );
    await result;
    await tester.pump();

    expect(find.byType(ErrorView), findsOneWidget);
  });

  testWidgets(
    'Show error view and then a success view after tap on retry button',
    (tester) async {
      repository.resultCompleter = Completer<List<Representative>>();

      await pumpScreen(tester);

      final result = viewModel.getRepresentativesList();
      await tester.pump();

      expect(find.byType(RepresentativesLoadingSkeletonView), findsOneWidget);
      repository.resultCompleter!.completeError(
        Exception('Error during request'),
      );
      await result;
      await tester.pump();

      expect(find.byType(ErrorView), findsOneWidget);

      repository.resultCompleter = Completer<List<Representative>>();
      await tester.tap(find.byType(FilledButton));
      await tester.pump();
      expect(find.byType(RepresentativesLoadingSkeletonView), findsOneWidget);

      repository.resultCompleter!.complete([fakeRepresentative]);
      await tester.pump();

      expect(find.byType(RepresentativesSuccessContent), findsOneWidget);
      expect(find.byType(RepresentativesListItem), findsOneWidget);
    },
  );
}
