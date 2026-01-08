import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/theme/theme_data.dart';
import 'package:minesweeper/src/presentation/home/screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeData,
      home: HomeScreen(),
    );
  }
}
