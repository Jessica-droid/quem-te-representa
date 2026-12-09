import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';
import 'package:quem_te_representa/features/representatives/widgets/representatives_list_item.dart';

class RepresentativesList extends StatelessWidget {
  const RepresentativesList({
    super.key,
    required this._representativesList,
    required this.onItemClick,
    required this.onFavoriteClick,
  });

  final Future<List<Representative>> _representativesList;
  final void Function(Representative) onItemClick;
  final void Function(Representative) onFavoriteClick;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _representativesList,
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

        return ListView.separated(
          itemCount: items.length,
          separatorBuilder: (BuildContext context, int index) =>
              SizedBox(height: 8),
          itemBuilder: (context, index) {
            final representative = items[index];

            return RepresentativesListItem(
              representative: representative,
              onItemClick: onItemClick,
              onFavoriteClick: onFavoriteClick,
            );
          },
        );
      },
    );
  }
}
