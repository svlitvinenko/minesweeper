import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:minesweeper/src/domain/models/board_entity.dart';
import 'package:minesweeper/src/domain/models/cell_entity.dart';
import 'package:minesweeper/src/presentation/game/widgets/cell.dart';

class Board extends StatelessWidget {
  const Board({
    super.key,
    required this.controller,
    required this.onOpenPressed,
    required this.onMarkPressed,
  });

  final ValueListenable<BoardEntity> controller;

  final void Function(CellEntity cell) onOpenPressed;
  final void Function(CellEntity cell) onMarkPressed;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: ValueListenableBuilder<BoardEntity>(
        valueListenable: controller,
        builder: (context, board, child) {
          return Column(
            children: List.generate(board.difficulty.size, (y) {
              return Expanded(
                child: Row(
                  children: List.generate(board.difficulty.size, (x) {
                    final CellEntity cell = board.getCellAt(x: x, y: y);
                    return Expanded(
                      child: Cell(
                        cell: cell,
                        board: board,
                        onOpenPressed: () => onOpenPressed(cell),
                        onMarkPressed: () => onMarkPressed(cell),
                      ),
                    );
                  }),
                ),
              );
            }),
          );
        },
      ),
    );
  }
}
