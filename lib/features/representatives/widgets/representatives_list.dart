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

  final List<Representative> _representativesList;
  final void Function(Representative) onItemClick;
  final void Function(Representative) onFavoriteClick;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _representativesList.length,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final representative = _representativesList[index];

        return RepresentativesListItem(
          representative: representative,
          onItemClick: onItemClick,
          onFavoriteClick: onFavoriteClick,
        );
      },
    );
  }
}
