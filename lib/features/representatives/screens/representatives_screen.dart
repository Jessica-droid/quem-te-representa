import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/network/api_client.dart';
import 'package:quem_te_representa/features/representatives/data/representatives_api.dart';
import 'package:quem_te_representa/features/representatives/data/representatives_repository.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';
import 'package:quem_te_representa/features/representatives/widgets/representatives_list.dart';

class RepresentativesScreen extends StatefulWidget {
  const RepresentativesScreen({super.key});

  @override
  State<RepresentativesScreen> createState() => _RepresentativesScreenState();
}

class _RepresentativesScreenState extends State<RepresentativesScreen> {
  // TODO remove after viewmodel setup
  final _repository = RepresentativesRepositoryImpl(
    RepresentativesApi(ApiClient.dio),
  );

  late final Future<List<Representative>> _future;

  @override
  void initState() {
    super.initState();
    _future = _repository.getRepresentatives();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Deputados')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: RepresentativesList(
                representativesList: _future,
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
    );
  }
}
