import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/network/api_client.dart';
import 'package:quem_te_representa/features/representatives/data/representatives_api.dart';
import 'package:quem_te_representa/features/representatives/data/representatives_repository.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';

class RepresentativesList extends StatefulWidget {
  const RepresentativesList({super.key});

  @override
  State<StatefulWidget> createState() => _RepresentativesListState();
}

class _RepresentativesListState extends State<RepresentativesList> {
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
    return FutureBuilder(
      future: _future,
      builder: (context, snapshot) {
        //TODO transfer the state control to viewmodel
        if (snapshot.connectionState != ConnectionState.done) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Text('Erro ao realizar busca: ${snapshot.error}'),
          );
        }

        final items = snapshot.data!;

        return ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final representative = items[index];

            return _representativeListItem(representative);
          },
        );
      },
    );
  }
}

Widget _representativeListItem(Representative representative) => ListTile(
  leading: CircleAvatar(
    child: ClipOval(
      child: Image.network(
        representative.photoUrl,
        width: 40,
        height: 40,
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const Icon(Icons.person),
      ),
    ),
  ),
  title: Text(representative.name),
  subtitle: Text('${representative.partyAcronym} · ${representative.state}'),
  trailing: IconButton(
    onPressed: () {
      //TODO setup favorite function
    },
    icon: Icon(Icons.star),
  ),
);
