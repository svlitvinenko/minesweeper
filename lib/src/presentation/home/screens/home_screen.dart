import 'package:flutter/material.dart';
import 'package:minesweeper/src/domain/models/difficulty.dart';
import 'package:minesweeper/src/presentation/common/components/constrained_body.dart';
import 'package:minesweeper/src/presentation/common/components/logo.dart';
import 'package:minesweeper/src/presentation/common/components/mine_container.dart';
import 'package:minesweeper/src/presentation/common/components/mine_text_button.dart';
import 'package:minesweeper/src/presentation/common/components/sound_button.dart';
import 'package:minesweeper/src/presentation/common/dimensions/insets.dart';
import 'package:minesweeper/src/presentation/common/dimensions/interface_scales.dart';
import 'package:minesweeper/src/presentation/game/modals/difficulty_modal.dart';
import 'package:minesweeper/src/presentation/game/screens/game_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MineContainer(
        padding: EdgeInsets.zero,
        child: ConstrainedBody(
          maxScale: InterfaceScales.medium,
          child: Padding(
            padding: context.safeList,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Spacer(flex: 2),
                Logo(isAuthorEnabled: true),
                Spacer(flex: 2),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SoundButton(),
                      Expanded(
                        child: MineTextButton(
                          text: 'Play',
                          onPressed: onPlayPressed,
                        ),
                      ),
                    ],
                  ),
                ),

                Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> onPlayPressed() async {
    final Difficulty? difficulty = await showDifficultyModal(context);
    if (!mounted || !context.mounted) return;
    if (difficulty == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GameScreen(difficulty: difficulty),
      ),
    );
  }
}
