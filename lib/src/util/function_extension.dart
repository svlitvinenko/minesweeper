import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:minesweeper/src/infrastructure/audio_player_factory.dart';

final AudioPlayer hapticAudioPlayer = MineAudioPlayer.create();

Future<void> _playSound() async {
  await hapticAudioPlayer.play(AssetSource('sounds/click.mp3'));
}

extension ZeroArgumentsVoidFunctionExtension on void Function()? {
  void Function()? get withHapticFeedBack {
    if (this == null) return this;
    return () {
      HapticFeedback.lightImpact();
      this?.call();
      _playSound();
    };
  }
}

extension OneArgumentVoidFunctionExtension<T> on void Function(T)? {
  void Function(T)? get withHapticFeedBack {
    if (this == null) return this;
    return (v) {
      HapticFeedback.lightImpact();
      this?.call(v);
      _playSound();
    };
  }
}

extension TwoArgumentsVoidFunctionExtension<T1, T2> on void Function(T1, T2)? {
  void Function(T1, T2)? get withHapticFeedBack {
    if (this == null) return this;
    return (v1, v2) {
      HapticFeedback.lightImpact();
      this?.call(v1, v2);
      _playSound();
    };
  }
}
