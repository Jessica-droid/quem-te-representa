import 'package:material_ui/material_ui.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key, required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Relatório de gastos')),
      body: Center(child: const Text('Relatório de gastos')),
    );
  }
}
