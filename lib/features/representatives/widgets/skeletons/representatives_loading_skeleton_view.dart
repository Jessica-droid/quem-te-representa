import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/ui/widgets/skeleton/skeleton_pulse_view.dart';
import 'package:quem_te_representa/features/representatives/widgets/skeletons/representatives_list_item_skeleton.dart';

class RepresentativesLoadingSkeletonView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Carregando deputados',
    child: ExcludeSemantics(
      child: SkeletonPulseView(
        child: ListView.separated(
          separatorBuilder: (BuildContext context, int index) =>
              const SizedBox(height: 8),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 8,
          itemBuilder: (_, _) => const RepresentativesListItemSkeleton(),
        ),
      ),
    ),
  );
}
