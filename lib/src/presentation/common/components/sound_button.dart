import 'package:flutter/material.dart';
import 'package:minesweeper/src/infrastructure/audio_player_factory.dart';
import 'package:minesweeper/src/presentation/common/components/mine_icon_button.dart';

class SoundButton extends StatelessWidget {
  const SoundButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isSoundEnabled,
      builder: (context, isEnabled, child) {
        return MineIconButton(
          icon: Icon(isEnabled ? Icons.volume_up : Icons.volume_off),
          onPressed: toggleSound,
        );
      },
    );
  }
}
