import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quem_te_representa/core/ui/widgets/screen_state_handler.dart';
import 'package:quem_te_representa/features/representatives/screens/representatives/representatives_viewmodel.dart';
import 'package:quem_te_representa/features/representatives/widgets/representatives_list.dart';

class RepresentativesScreen extends StatelessWidget {
  const RepresentativesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<RepresentativesViewModel>().state;
    final viewModel = context.read<RepresentativesViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Deputados')),
      body: ScreenStateHandler(
        state: state,
        successContent: (content) => Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: RepresentativesList(
                  representativesList: content.representativesList,
                  onItemClick: (representative) {
                    // TODO setup onItem click
                  },
                  onFavoriteClick: (representative) {
                    // TODO setup onFavorite
                  },
                ),
              ),
            ],
          ),
        ),
        onRetryClick: () {
          viewModel.getRepresentativesList();
        },
      ),
    );
  }
}
