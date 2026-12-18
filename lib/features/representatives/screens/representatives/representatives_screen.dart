import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quem_te_representa/core/ui/widgets/views/screen_state_handler.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_viewmodel.dart';
import 'package:quem_te_representa/features/representatives/widgets/representatives_list.dart';
import 'package:quem_te_representa/features/representatives/widgets/skeletons/representatives_loading_skeleton_view.dart';

class RepresentativesScreen extends StatelessWidget {
  const RepresentativesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<RepresentativesViewModel>().state;
    final viewModel = context.read<RepresentativesViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Deputados')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ScreenStateHandler(
          state: state,
          customLoadingContent: const RepresentativesLoadingSkeletonView(),
          successContent: (content) => RepresentativesSuccessContent(
            representativesList: content.representativesList,
            onItemClick: (representative) {
              // TODO setup onItemClick
            },
            onFavoriteClick: (representative) {
              // TODO setup onFavoriteClick
            },
          ),
          onRetryClick: () {
            viewModel.getRepresentativesList();
          },
        ),
      ),
    );
  }
}

class RepresentativesSuccessContent extends StatelessWidget {
  const new({
    super.key,
    required this.representativesList,
    required this.onItemClick,
    required this.onFavoriteClick,
  });

  final List<Representative> representativesList;
  final void Function(Representative) onItemClick;
  final void Function(Representative) onFavoriteClick;

  @override
  Widget build(BuildContext context) => RepresentativesList(
    representativesList: representativesList,
    onItemClick: onItemClick,
    onFavoriteClick: onFavoriteClick,
  );
}
