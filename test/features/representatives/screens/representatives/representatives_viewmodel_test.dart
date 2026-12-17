import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:quem_te_representa/core/ui/state/base_ui_state.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_screen_state.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_viewmodel.dart';

import '../../data/fake_representatives_repository.dart';
import '../../models/fake_representative.dart';

void main() {
  late FakeRepresentativesRepository repository;
  late RepresentativesViewModel viewModel;

  setUp(() {
    repository = FakeRepresentativesRepository();
    viewModel = RepresentativesViewModel(repository);
  });

  tearDown(() {
    viewModel.dispose();
  });

  group('RepresentativesViewModel', () {
    test('Should initiates with loading state', () {
      expect(viewModel.state, isA<LoadingState<RepresentativesScreenState>>());
    });

    test(
      'Should show success content after get request data successfully',
      () async {
        repository.result = [fakeRepresentative];

        final emittedState = <BaseUiState>[];
        viewModel.addListener(() {
          emittedState.add(viewModel.state);
        });

        await viewModel.getRepresentativesList();

        expect(emittedState, [
          isA<LoadingState<RepresentativesScreenState>>(),
          isA<SuccessState<RepresentativesScreenState>>(),
        ]);

        expect(
          (viewModel.state as SuccessState<RepresentativesScreenState>)
              .data
              .representativesList[0]
              .id,
          1,
        );
      },
    );

    test('Should show an error when get an exception during request', () async {
      repository.error = Exception('Error during request');

      final emittedState = <BaseUiState>[];
      viewModel.addListener(() {
        emittedState.add(viewModel.state);
      });

      await viewModel.getRepresentativesList();

      expect(emittedState, [
        isA<LoadingState<RepresentativesScreenState>>(),
        isA<ErrorState<RepresentativesScreenState>>(),
      ]);

      expect(
        (viewModel.state as ErrorState<RepresentativesScreenState>).message,
        isNotNull,
      );
      expect(
        (viewModel.state as ErrorState<RepresentativesScreenState>).message,
        'Erro ao carregar lista de deputados',
      );
    });

    test(
      'Should ignore pending requests after viewModel is disposed',
      () async {
        final disposableViewModel = RepresentativesViewModel(repository);

        repository.resultCompleter = Completer<List<Representative>>();

        final result = disposableViewModel.getRepresentativesList();

        expect(
          disposableViewModel.state,
          isA<LoadingState<RepresentativesScreenState>>(),
        );

        disposableViewModel.dispose();

        repository.resultCompleter!.complete([fakeRepresentative]);
        await result;
        expect(
          disposableViewModel.state,
          isA<LoadingState<RepresentativesScreenState>>(),
        );
      },
    );
  });
}
