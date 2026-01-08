import 'package:flutter/material.dart';
import 'package:minesweeper/src/presentation/common/components/mine_text_button.dart';
import 'package:minesweeper/src/presentation/common/components/sound_button.dart';

class GameActions extends StatelessWidget {
  const GameActions({
    super.key,
    required this.onRestartPressed,
  });

  final void Function() onRestartPressed;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          SoundButton(),
          Expanded(
            child: MineTextButton(
              text: 'Restart',
              onPressed: onRestartPressed,
            ),
          ),
        ],
      ),
    );
  }
}
