import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ColorScheme colorScheme = ColorScheme.fromSeed(
  seedColor: Colors.blueGrey,
  primary: Colors.blueGrey.shade700,
  surface: Colors.blueGrey.shade100,
  onSurface: Colors.blueGrey.shade900,
  error: Colors.red.shade800,
);

final ThemeData themeData = ThemeData(
  useMaterial3: true,
  textTheme: GoogleFonts.pressStart2pTextTheme().apply(
    bodyColor: Colors.blueGrey.shade900,
    displayColor: Colors.blueGrey.shade900,
  ),
  scaffoldBackgroundColor: Colors.blueGrey.shade100,
  colorScheme: colorScheme,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.blueGrey.shade100,
    foregroundColor: Colors.blueGrey.shade900,
    elevation: 0,
    centerTitle: true,
  ),
);
