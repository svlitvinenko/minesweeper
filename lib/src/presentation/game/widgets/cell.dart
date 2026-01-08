import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:minesweeper/src/domain/models/bomb_neighbors.dart';
import 'package:minesweeper/src/domain/models/cell_entity.dart';
import 'package:minesweeper/src/domain/models/minesweeper.dart';
import 'package:minesweeper/src/domain/models/progress_entity.dart';

class Cell extends StatelessWidget {
  const Cell({
    super.key,
    required this.cell,
    required this.onOpenPressed,
    required this.minesweeper,
    required this.onMarkPressed,
  });

  final Minesweeper minesweeper;
  final CellEntity cell;

  final void Function() onOpenPressed;
  final void Function() onMarkPressed;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: minesweeper,
      builder: (context, value, child) {
        final BombNeighbors bombNeighbors = value.getBombsNear(cell: cell);
        final bool isFlagOffsetEnabled = value.progress is Lost && cell.isOpened && cell.isBomb;
        return AspectRatio(
          aspectRatio: 1,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double borderWidth = constraints.biggest.longestSide * 0.05;
              return GestureDetector(
                onTap: onOpenPressed,
                onSecondaryTap: onMarkPressed,
                onLongPress: onMarkPressed,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    color: cell.isOpened ? Colors.blueGrey.shade50 : Colors.blueGrey.shade100,
                    border: Border(
                      top: BorderSide(color: Colors.blueGrey.shade50, width: borderWidth),
                      left: BorderSide(color: Colors.blueGrey.shade50, width: borderWidth),
                      right: BorderSide(color: Colors.blueGrey.shade300, width: borderWidth),
                      bottom: BorderSide(color: Colors.blueGrey.shade300, width: borderWidth),
                    ),
                  ),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          Positioned.fill(
                            child: AnimatedOpacity(
                              opacity: cell.isOpened ? 1 : 0,
                              duration: Duration(milliseconds: 300),
                              child: switch (cell.isBomb) {
                                true => Center(
                                  child: SvgPicture.asset(
                                    'assets/images/bomb.svg',
                                    width: constraints.maxWidth * 2 / 3,
                                    height: constraints.maxHeight * 2 / 3,
                                  ),
                                ),
                                false => switch (bombNeighbors) {
                                  BombNeighbors.zero => SizedBox.expand(),
                                  _ => FittedBox(
                                    child: Transform.scale(
                                      scale: 0.5,
                                      child: Text(
                                        bombNeighbors.count.toString(),
                                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                          height: 1.0,
                                          color: switch (bombNeighbors) {
                                            BombNeighbors.zero => Colors.transparent,
                                            BombNeighbors.one => Colors.blueAccent.shade700,
                                            BombNeighbors.two => Colors.green,
                                            BombNeighbors.three => Colors.red,
                                            BombNeighbors.four => Colors.blue.shade900,
                                            BombNeighbors.five => Colors.black,
                                            BombNeighbors.six => Colors.black,
                                            BombNeighbors.seven => Colors.black,
                                            BombNeighbors.eight => Colors.black,
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                },
                              },
                            ),
                          ),
                          AnimatedPositioned(
                            left: 0,
                            top: 0,
                            right: isFlagOffsetEnabled ? constraints.maxHeight * 2 / 3 : 0,
                            bottom: isFlagOffsetEnabled ? constraints.maxHeight * 2 / 3 : 0,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOutCubic,
                            child: AnimatedOpacity(
                              opacity: cell.isMarked ? 1 : 0,
                              duration: Duration(milliseconds: 300),
                              child: Center(
                                child: AnimatedRotation(
                                  
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOutCubic,
                            turns: isFlagOffsetEnabled ? -0.125 : 0,
                                  child: Transform.scale(
                                    scale: 1.25,
                                    child: Image.asset(
                                      'assets/images/flag.png',
                                      width: constraints.maxWidth * 2 / 3,
                                      height: constraints.maxHeight * 2 / 3,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
