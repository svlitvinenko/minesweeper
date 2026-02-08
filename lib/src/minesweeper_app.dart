import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/theme/theme_data.dart';
import 'package:minesweeper/src/presentation/home/screens/home_screen.dart';

class MinesweeperApp extends StatelessWidget {
  const MinesweeperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeData,
      home: HomeScreen(),
    );
  }
}
