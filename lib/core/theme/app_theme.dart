import 'package:material_ui/material_ui.dart';

final light = ThemeData(
  useMaterial3: true,
  colorScheme: .fromSeed(seedColor: const Color(0xFF00695C)),
  appBarTheme: AppBarTheme(
    centerTitle: false,
    titleTextStyle: TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 24,
      color: Colors.grey.shade900,
    ),
    foregroundColor: Colors.grey.shade900,
  ),
);
