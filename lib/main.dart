import 'package:flutter/material.dart';
import 'package:minesweeper/src/infrastructure/mine_audio_player.dart';
import 'package:minesweeper/src/infrastructure/window_management.dart';
import 'package:minesweeper/src/minesweeper_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    MineAudioPlayer.initialize(),
    WindowManagement.initialize(),
  ]);
  runApp(const MinesweeperApp());
}
