import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/features/representatives/models/representative.dart';

class RepresentativesListItem extends StatelessWidget {
  const RepresentativesListItem({
    super.key,
    required this.representative,
    required this.onItemClick,
    required this.onFavoriteClick,
  });

  final Representative representative;
  final void Function(Representative) onItemClick;
  final void Function(Representative) onFavoriteClick;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade400, width: 1),
      ),
      leading: CircleAvatar(
        radius: 20,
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
      title: Text(
        representative.name,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.grey.shade900,
        ),
      ),
      subtitle: Text(
        '${representative.partyAcronym} · ${representative.state}',
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
          color: Colors.grey.shade700,
        ),
      ),
      trailing: IconButton(
        onPressed: () => onFavoriteClick(representative),
        icon: Icon(
          Icons.star_border_outlined,
          color: Colors.orange.shade600,
          size: 26,
        ),
      ),
      onTap: () => onItemClick(representative),
    );
  }
}
