import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:minesweeper/src/domain/models/minesweeper.dart';
import 'package:minesweeper/src/presentation/common/components/mine_icon_button.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';
import 'package:minesweeper/src/presentation/game/widgets/game_status.dart';
import 'package:minesweeper/src/presentation/game/widgets/game_timer.dart';

class GameAppBar extends StatelessWidget implements PreferredSizeWidget {
  const GameAppBar({
    super.key,
    required this.minesweeper,
    required this.audioPlayer,
  });

  final Minesweeper minesweeper;
  final AudioPlayer audioPlayer;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MineIconButton(
          icon: const Icon(
            Icons.chevron_left_sharp,
            size: Spaces.giantExtent,
          ),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        Expanded(
          child: GameStatus(controller: minesweeper),
        ),
        GameTimer(minesweeper: minesweeper, audioPlayer: audioPlayer),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 12);
}
