import 'package:flutter/foundation.dart';
import 'package:quem_te_representa/core/ui/state/base_ui_state.dart';
import 'package:quem_te_representa/core/ui/state/base_viewmodel.dart';
import 'package:quem_te_representa/features/representatives/data/representatives_repository.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_screen_state.dart';

class RepresentativesViewModel
    extends BaseViewModel<RepresentativesScreenState> {
  final RepresentativesRepository _repository;

  RepresentativesViewModel(this._repository);

  Future<void> getRepresentativesList() async {
    setState(const LoadingState());
    try {
      final representatives = await _repository.getRepresentatives();
      setState(
        SuccessState(
          RepresentativesScreenState(representativesList: representatives),
        ),
      );
    } catch (e) {
      debugPrint('$e');
      setState(
        const ErrorState(message: "Erro ao carregar lista de deputados"),
      );
    }
  }
}
