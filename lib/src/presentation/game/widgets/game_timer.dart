import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:minesweeper/src/domain/models/minesweeper.dart';
import 'package:minesweeper/src/domain/models/progress_entity.dart';
import 'package:minesweeper/src/presentation/common/components/mine_container.dart';
import 'package:minesweeper/src/presentation/common/components/spacing.dart';
import 'package:minesweeper/src/presentation/common/dimensions/interface_scales.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';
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

class _GameTimerState extends State<GameTimer> with TickerProviderStateMixin {
  late final Timer timer;
  late final ValueNotifier<Duration> timeLeft;
  late final ValueNotifier<bool> isBlinkingController;
  late final AnimationController blinkController;

  @override
  void initState() {
    blinkController = AnimationController(vsync: this, duration: Duration(milliseconds: 125));
    isBlinkingController = ValueNotifier(false);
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
    widget.minesweeper.addListener(onGameChaged);
    Future.microtask(blink);
  }

  @override
  void dispose() {
    widget.minesweeper.removeListener(onGameChaged);
    blinkController.dispose();
    isBlinkingController.dispose();
    timeLeft.dispose();
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final InterfaceScales scale = InterfaceScales.suitableFor(size: MediaQuery.sizeOf(context));
    final bool isCompact = scale == InterfaceScales.compact;
        return MineContainer(
          padding: isCompact ? EdgeInsets.all(Spaces.smallExtent) : null,
          color: Color.lerp(Theme.of(context).colorScheme.error, Colors.black, 0.80),
          child: ValueListenableBuilder(
            valueListenable: timeLeft,
            builder: (context, timeLeft, _) {
              return AnimatedBuilder(
                animation: blinkController,
                builder: (context, child) {
                  final bool isFaded = blinkController.value > 0.5;
                  final Color foregroundColor = switch (isFaded) {
                    true => Theme.of(context).colorScheme.error.withValues(alpha: 0.25),
                    false => Theme.of(context).colorScheme.error,
                  };
                  return Row(
                    children: [
                      if (!isCompact) ...[
                        SvgPicture.asset(
                          'assets/images/bomb.svg',
                          colorFilter: ColorFilter.mode(
                            foregroundColor,
                            BlendMode.srcIn,
                          ),
                          width: Spaces.giantExtent,
                          height: Spaces.giantExtent,
                        ),
                        Spacing.extraLarge(),
                      ],
                      SevenSegmentDisplay(
                        backgroundColor: Colors.transparent,
                        segmentStyle: switch (isFaded) {
                          true => RectSegmentStyle(
                            disabledColor: Theme.of(context).colorScheme.error.withValues(alpha: 0.05),
                            enabledColor: foregroundColor,
                          ),
                          false => RectSegmentStyle(
                            disabledColor: Theme.of(context).colorScheme.error.withValues(alpha: 0.05),
                            enabledColor: foregroundColor,
                          ),
                        },
                        value:
                            "${timeLeft.inMinutes.toString().padLeft(2, '0')}:${(timeLeft.inSeconds % 60).toString().padLeft(2, '0')}",
                        size: isCompact ? 2 : 3.0,
                      ),
                    ],
                  );
                },
              );
            },
          ),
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

      if (percentDeadlineLeft < 0.4) {
        isBlinkingController.value = true;
      } else if (isBlinkingController.value) {
        isBlinkingController.value = false;
      }
    } else {
      isBlinkingController.value = false;
    }
  }

  FutureOr<void> blink() async {
    if (!mounted || !context.mounted) return;
    if (isBlinkingController.value) {
      await blinkController.forward();
      await blinkController.reverse();
    } else {
      await Future.delayed(blinkController.duration ?? Duration(milliseconds: 250));
    }
    blink();
  }

  void onGameChaged() {
    if (widget.minesweeper.value.progress is! Progress) {
      isBlinkingController.value = false;
    }
  }
}
