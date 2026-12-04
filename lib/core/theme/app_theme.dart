import 'package:material_ui/material_ui.dart';

final light = ThemeData(
  useMaterial3: true,
  colorScheme: .fromSeed(seedColor: const Color(0xFF00695C)),
  appBarTheme: AppBarTheme(
    centerTitle: false,
    backgroundColor: const Color(0xFF89ACA7),
    titleTextStyle: TextStyle(
      color: Color(0xFF2D3530),
      fontWeight: FontWeight.bold,
      fontSize: 20.0,
    ),
    actionsIconTheme: IconThemeData(color: Color(0xFF2D3530)),
    iconTheme: IconThemeData(color: Color(0xFF2D3530)),
  ),
);
