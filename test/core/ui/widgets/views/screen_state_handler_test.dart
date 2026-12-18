import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quem_te_representa/core/ui/state/base_ui_state.dart';
import 'package:quem_te_representa/core/ui/widgets/views/error_view.dart';
import 'package:quem_te_representa/core/ui/widgets/views/screen_state_handler.dart';

void main() {
  Future<void> pumpScreen({
    required WidgetTester tester,
    required BaseUiState<String> state,
    Widget? customLoadingContent,
  }) => tester.pumpWidget(
    MaterialApp(
      home: ScreenStateHandler(
        onRetryClick: () {},
        state: state,
        successContent: (data) => Text(data),
        customLoadingContent: customLoadingContent,
      ),
    ),
  );

  group('Screen state handler scenarios test', () {
    testWidgets(
      'Show default loading view when there is not custom loading set',
      (tester) async {
        await pumpScreen(tester: tester, state: LoadingState());
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
      },
    );

    testWidgets('Show custom loading instead of default', (tester) async {
      await pumpScreen(
        tester: tester,
        state: LoadingState(),
        customLoadingContent: Text('custom'),
      );
      expect(find.text('custom'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });

    testWidgets('Show success content when receive success state', (
      tester,
    ) async {
      await pumpScreen(tester: tester, state: SuccessState('Ok'));
      expect(find.text('Ok'), findsOneWidget);
    });

    testWidgets('Show error view when receive error state', (tester) async {
      await pumpScreen(
        tester: tester,
        state: ErrorState(message: 'falhou'),
      );
      expect(find.byType(ErrorView), findsOneWidget);
      expect(find.text('falhou'), findsOneWidget);
    });
  });
}
