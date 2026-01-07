import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:minesweeper/src/domain/models/board_entity.dart';
import 'package:minesweeper/src/domain/models/cell_entity.dart';
import 'package:minesweeper/src/domain/models/coordinates_entity.dart';
import 'package:minesweeper/src/domain/models/difficulty.dart';
import 'package:minesweeper/src/domain/models/progress_entity.dart';
import 'package:minesweeper/src/presentation/common/components/constrained_body.dart';
import 'package:minesweeper/src/presentation/common/dimensions/interface_scales.dart';
import 'package:minesweeper/src/presentation/game/modals/difficulty_modal.dart';
import 'package:minesweeper/src/presentation/game/widgets/board.dart';
import 'package:minesweeper/src/presentation/game/widgets/confetti_wrapper.dart';
import 'package:minesweeper/src/presentation/game/widgets/game_actions.dart';
import 'package:minesweeper/src/presentation/game/widgets/game_status.dart';
import 'package:minesweeper/src/util/trigger.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key, required this.difficulty});

  final Difficulty difficulty;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final ValueNotifier<BoardEntity> controller;
  late final Trigger confettiTrigger;
  late final GlobalKey boardKey;

  late final AudioPlayer clickAudioPlayer;
  late final AudioPlayer markAudioPlayer;
  late final AudioPlayer victoryAudioPlayer;
  late final AudioPlayer failAudioPlayer;
  late final AudioPlayer bombAudioPlayer;

  @override
  void initState() {
    boardKey = GlobalKey();
    controller = ValueNotifier(BoardEntity.empty(difficulty: widget.difficulty));
    confettiTrigger = Trigger();
    controller.addListener(onBoardChanged);
    clickAudioPlayer = AudioPlayer();
    markAudioPlayer = AudioPlayer();
    victoryAudioPlayer = AudioPlayer();
    failAudioPlayer = AudioPlayer();
    bombAudioPlayer = AudioPlayer();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    confettiTrigger.dispose();
    clickAudioPlayer.dispose();
    markAudioPlayer.dispose();
    victoryAudioPlayer.dispose();
    failAudioPlayer.dispose();
    bombAudioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: GameStatus(controller: controller),
      ),
      body: ConfettiWrapper(
        trigger: confettiTrigger,
        child: ConstrainedBody(
          maxScale: InterfaceScales.medium,
          child: Column(
            children: [
              Spacer(),
              Align(
                child: Board(
                  key: boardKey,
                  controller: controller,
                  onMarkPressed: onCellMarkPressed,
                  onOpenPressed: onCellOpenPressed,
                ),
              ),
              Expanded(
                flex: 2,
                child: GameActions(
                  onRestartPressed: onRestartPressed,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void onCellOpenPressed(CellEntity cell) {
    playClickSound();
    controller.value = controller.value.open(cell);
  }

  void onCellMarkPressed(CellEntity cell) {
    playMarkSound();
    controller.value = controller.value.mark(cell);
  }

  Future<void> onRestartPressed() async {
    final Difficulty? difficulty = await showDifficultyModal(context);
    if (!mounted || !context.mounted) return;
    if (difficulty == null) return;
    controller.value = BoardEntity.empty(difficulty: difficulty);
  }

  void onBoardChanged() {
    final status = controller.value.progress;
    switch (status) {
      case NotStarted():
        HapticFeedback.mediumImpact();
        return;
      case Lost():
        HapticFeedback.heavyImpact();
        _playExplosion(
          context,
          coordinates: status.coordinates,
        );
      case Won():
        HapticFeedback.heavyImpact();
        confettiTrigger.trigger();
        playVictorySound();
      case Progress():
        HapticFeedback.mediumImpact();
        return;
    }
  }

  void _playExplosion(BuildContext context, {required CoordinatesEntity coordinates}) {
    playBombSound();
    playFailSound();
    final Difficulty difficulty = controller.value.difficulty;
    final RenderBox renderBox = boardKey.currentContext?.findRenderObject() as RenderBox;
    final Offset boardOffset = renderBox.localToGlobal(Offset.zero);
    final Size boardSize = renderBox.size;
    final Size size = Size(
      boardSize.width / difficulty.size,
      boardSize.height / difficulty.size,
    );
    final Offset offset = boardOffset + Offset(coordinates.x * size.width, coordinates.y * size.height);

    _showOverlay(context, offset, size);
  }

  void _showOverlay(BuildContext context, Offset offset, Size size) {
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        left: offset.dx,
        top: offset.dy,
        width: size.width,
        height: size.height,
        child: IgnorePointer(
          child: Transform.scale(
            scale: 4,
            child: Lottie.asset(
              'assets/animations/explosion.json',
              repeat: false,
              onLoaded: (composition) {
                Future.delayed(composition.duration, () {
                  overlayEntry.remove();
                });
              },
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(overlayEntry);
  }

  Future<void> playVictorySound() async {
    await victoryAudioPlayer.stop();
    await victoryAudioPlayer.play(AssetSource('sounds/victory.mp3'));
  }

  Future<void> playBombSound() async {
    await bombAudioPlayer.stop();
    await bombAudioPlayer.play(AssetSource('sounds/bomb.mp3'));
  }

  Future<void> playFailSound() async {
    await Future.delayed(Duration(milliseconds: 400));
    await failAudioPlayer.stop();
    await failAudioPlayer.play(AssetSource('sounds/fail.mp3'));
  }

  Future<void> playMarkSound() async {
    await markAudioPlayer.stop();
    await markAudioPlayer.play(AssetSource('sounds/mark.mp3'));
  }

  Future<void> playClickSound() async {
    await clickAudioPlayer.stop();
    await clickAudioPlayer.play(AssetSource('sounds/click.mp3'));
  }
}
