import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/ui/widgets/skeleton/skeleton_box.dart';

class RepresentativesListItemSkeleton extends StatelessWidget {
  const RepresentativesListItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade400, width: 1),
      ),
      leading: const SkeletonBox(height: 40, width: 40, radius: 20),
      title: FractionallySizedBox(
        widthFactor: 0.7,
        alignment: Alignment.centerLeft,
        child: SkeletonBox(height: 16, color: Colors.grey.shade300),
      ),
      subtitle: const FractionallySizedBox(
        widthFactor: 0.3,
        alignment: Alignment.centerLeft,
        child: SkeletonBox(height: 12),
      ),
      trailing: const SizedBox.square(
        dimension: 48,
        child: Center(child: SkeletonBox(height: 26, width: 26, radius: 13)),
      ),
    );
  }
}
