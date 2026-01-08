import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:minesweeper/src/domain/models/minesweeper.dart';
import 'package:minesweeper/src/presentation/common/components/mine_icon_button.dart';
import 'package:minesweeper/src/presentation/common/dimensions/interface_scales.dart';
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
    final InterfaceScales scale = InterfaceScales.suitableFor(size: MediaQuery.sizeOf(context));
    final bool isCompact = scale == InterfaceScales.compact;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: isCompact ? Spaces.mediumExtent * 4 : Spaces.giantExtent * 3,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MineIconButton(
                icon: Icon(
                  Icons.chevron_left_sharp,
                  size: switch (isCompact) {
                    true => Spaces.extraLargeExtent,
                    false => Spaces.giantExtent,
                  },
                ),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              Expanded(
                child: GameStatus(
                  controller: minesweeper,
                ),
              ),
              GameTimer(minesweeper: minesweeper, audioPlayer: audioPlayer),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 12);
}
