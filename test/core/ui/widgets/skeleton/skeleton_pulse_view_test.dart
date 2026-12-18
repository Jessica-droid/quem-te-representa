import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/ui/widgets/skeleton/skeleton_pulse_view.dart';

void main() {
  Future<void> pumpPulse({
    required WidgetTester tester,
    required Widget child,
    bool disableAnimation = false,
  }) => tester.pumpWidget(
    MaterialApp(
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: disableAnimation),
        child: SkeletonPulseView(child: child),
      ),
    ),
  );

  group('Testing skeleton pulse scenarios', () {
    testWidgets(
      "Don't move the skeleton if the device have animations disabled",
      (tester) async {
        await pumpPulse(
          tester: tester,
          child: Text('MotionDisabled'),
          disableAnimation: true,
        );

        await tester.pumpAndSettle();
        expect(tester.hasRunningAnimations, isFalse);
        final fade = tester.widget<FadeTransition>(
          find.descendant(
            of: find.byType(SkeletonPulseView),
            matching: find.byType(FadeTransition),
          ),
        );
        expect(fade.opacity.value, 1);
      },
    );

    testWidgets(
      'Running skeleton animation if the device have animations enabled',
      (tester) async {
        await pumpPulse(tester: tester, child: Text('MotionEnabled'));

        await tester.pump();
        expect(tester.hasRunningAnimations, isTrue);
      },
    );

    testWidgets('Stops pulsing when animations are disabled at runtime', (
      tester,
    ) async {
      await pumpPulse(tester: tester, child: Text('MotionTest'));

      await tester.pump();
      expect(tester.hasRunningAnimations, isTrue);

      await pumpPulse(
        tester: tester,
        child: Text('MotionTest'),
        disableAnimation: true,
      );

      await tester.pump();
      expect(tester.hasRunningAnimations, isFalse);
    });
  });
}
