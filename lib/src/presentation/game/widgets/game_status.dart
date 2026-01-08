import 'package:flutter/material.dart';
import 'package:minesweeper/src/domain/models/minesweeper.dart';
import 'package:minesweeper/src/domain/models/progress_entity.dart';
import 'package:minesweeper/src/presentation/common/components/mine_container.dart';
import 'package:minesweeper/src/presentation/common/dimensions/interface_scales.dart';

class GameStatus extends StatelessWidget {
  const GameStatus({
    super.key,
    required this.controller,
  });

  final Minesweeper controller;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final InterfaceScales scale = InterfaceScales.suitableFor(size: MediaQuery.sizeOf(context));
        final bool isCompact = scale == InterfaceScales.compact;
        final TextStyle? baseStyle = switch (isCompact) {
          true => Theme.of(context).textTheme.bodySmall?.copyWith(
            height: 1.0,
          ),
          false => Theme.of(context).textTheme.headlineMedium?.copyWith(
            height: 1.0,
          ),
        };
        return MineContainer(
          child: Align(
            alignment: Alignment.centerLeft,
            child: ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, _) {
                final ProgressEntity progress = value.progress;
                return switch (progress) {
                  NotStarted() => Text(
                    'Open any cell',
                    style: baseStyle?.copyWith(
                      height: 1.0,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Lost() => Text(
                    'You lost!',
                    style: baseStyle?.copyWith(
                      height: 1.0,
                      color: Colors.red,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Won() => Text(
                    'You won!',
                    style: baseStyle?.copyWith(
                      height: 1.0,
                      color: Colors.green,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Progress() => Text(
                    '${progress.marks} / ${progress.bombsTotal} marked',
                    style: baseStyle?.copyWith(
                      height: 1.0,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                };
              },
            ),
          ),
        );
      },
    );
  }
}
