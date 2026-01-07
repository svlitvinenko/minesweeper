import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:minesweeper/src/domain/models/minesweeper.dart';
import 'package:minesweeper/src/domain/models/progress_entity.dart';
import 'package:segment_display/segment_display.dart';

class GameTimer extends StatefulWidget {
  const GameTimer({
    super.key,
    required this.minesweeper,
    required this.audioPlayer,
  });

  final Minesweeper minesweeper;
  final AudioPlayer audioPlayer;

  @override
  State<GameTimer> createState() => _GameTimerState();
}

class _GameTimerState extends State<GameTimer> {
  late final Timer timer;
  late final ValueNotifier<Duration> timeLeft;

  @override
  void initState() {
    timeLeft = ValueNotifier(Duration.zero);
    timer = Timer.periodic(Duration(milliseconds: 100), (_) {
      final Duration time = switch (widget.minesweeper.value.progress) {
        NotStarted() => widget.minesweeper.difficulty.duration,
        Lost(reason: final reason) => switch (reason) {
          LostReason.openedBomb => timeLeft.value,
          LostReason.deadline => Duration.zero,
        },
        Won() => timeLeft.value,
        Progress() => switch (widget.minesweeper.value.deadline) {
          final DateTime deadline => deadline.difference(DateTime.now()) + Duration(seconds: 1),
          null => widget.minesweeper.difficulty.duration,
        },
      };
      timeLeft.value = Duration(seconds: time.inSeconds);
    });
    super.initState();

    timeLeft.addListener(onTimeChanged);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: timeLeft,
      builder: (context, timeLeft, _) {
        return SevenSegmentDisplay(
          backgroundColor: Colors.transparent,
          segmentStyle: RectSegmentStyle(
            disabledColor: Theme.of(context).colorScheme.error.withValues(alpha: 0.05),
            enabledColor: Theme.of(context).colorScheme.error,
          ),
          value:
              "${timeLeft.inMinutes.toString().padLeft(2, '0')}:${(timeLeft.inSeconds % 60).toString().padLeft(2, '0')}",
          size: 3.0,
        );
      },
    );
  }

  Future<void> onTimeChanged() async {
    if (widget.minesweeper.value.progress is Progress) {
      final double percentDeadlineLeft =
          timeLeft.value.inMilliseconds / widget.minesweeper.difficulty.duration.inMilliseconds;
      final double volume = (1 - percentDeadlineLeft).clamp(0.1, 1.0);
      await widget.audioPlayer.setVolume(volume);
      await widget.audioPlayer.play(AssetSource('sounds/tick.mp3'));
    }
  }
}
