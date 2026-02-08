import 'package:audio_session/audio_session.dart';
import 'package:audioplayers/audioplayers.dart' hide AVAudioSessionCategory;
import 'package:flutter/foundation.dart';

final ValueNotifier<bool> _isSoundEnabled = ValueNotifier(true);
ValueListenable<bool> get isSoundEnabled => _isSoundEnabled;

void toggleSound() {
  _isSoundEnabled.value = !_isSoundEnabled.value;
}

final class MineAudioPlayer extends AudioPlayer {
  MineAudioPlayer._({super.playerId});

  static MineAudioPlayer create({String? playerId}) {
    final MineAudioPlayer result = MineAudioPlayer._(playerId: playerId);
    result.setReleaseMode(ReleaseMode.stop);
    result.setVolume(1.0);
    _isSoundEnabled.addListener(result._onSoundEnabledChanged);
    return result;
  }

  double _volume = 1.0;

  @override
  Future<void> setVolume(double volume) async {
    _volume = volume;
    final double corrected = isSoundEnabled.value ? volume : 0.0;
    await super.setVolume(corrected);
  }

  @override
  Future<void> dispose() {
    _isSoundEnabled.removeListener(_onSoundEnabledChanged);
    return super.dispose();
  }

  Future<void> _onSoundEnabledChanged() async {
    final double corrected = isSoundEnabled.value ? _volume : 0.0;
    await super.setVolume(corrected);
  }

  @override
  Future<void> play(
    Source source, {
    double? volume,
    double? balance,
    AudioContext? ctx,
    Duration? position,
    PlayerMode? mode,
  }) async {
    await _onSoundEnabledChanged();
    await super.play(source, volume: volume, balance: balance, ctx: ctx, position: position, mode: mode);
  }

  static Future<void> initialize() async {
    final AudioSession session = await AudioSession.instance;
    await session.configure(
      const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.ambient,
        avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.mixWithOthers,
        avAudioSessionMode: AVAudioSessionMode.defaultMode,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.music,
          usage: AndroidAudioUsage.game,
        ),
        androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
      ),
    );
  }
}
