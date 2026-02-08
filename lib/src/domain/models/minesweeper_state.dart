import 'dart:math';

import 'package:collection/collection.dart';
import 'package:minesweeper/src/domain/models/cell.dart';
import 'package:minesweeper/src/domain/models/coordinates.dart';
import 'package:minesweeper/src/domain/models/difficulty.dart';
import 'package:minesweeper/src/domain/models/mine_neighbors.dart';
import 'package:minesweeper/src/domain/models/progress.dart';

final class MinesweeperState {
  static final Random _kRandom = Random.secure();
  final List<Cell> _cells;
  final Difficulty difficulty;
  final DateTime? deadline;

  MinesweeperState._(List<Cell> cells, this.difficulty, this.deadline) : _cells = cells;

  factory MinesweeperState.empty({required Difficulty difficulty}) {
    final List<Cell> cells = List.generate(
      difficulty.size,
      (y) => List.generate(
        difficulty.size,
        (x) => Cell(
          coordinates: Coordinates(x: x, y: y),
          isMine: false,
          isOpened: false,
          isMarked: false,
        ),
      ),
    ).expand((e) => e).toList();

    return MinesweeperState._(cells, difficulty, null);
  }

  factory MinesweeperState.generate({required Difficulty difficulty, Coordinates? except}) {
    final List<Cell> cells = List.generate(
      difficulty.size,
      (y) => List.generate(
        difficulty.size,
        (x) => Cell(
          coordinates: Coordinates(x: x, y: y),
          isMine: false,
          isOpened: false,
          isMarked: false,
        ),
      ),
    ).expand((e) => e).toList();

    for (int b = 0; b < difficulty.mines;) {
      final int x = _kRandom.nextInt(difficulty.size);
      final int y = _kRandom.nextInt(difficulty.size);
      final Cell at = cells.firstWhere((c) => c.coordinates.x == x && c.coordinates.y == y);

      if (except?.x == x && except?.y == y) continue;
      if (at.isMine) continue;

      final int indexOf = cells.indexOf(at);
      cells[indexOf] = Cell(
        coordinates: Coordinates(x: x, y: y),
        isMine: true,
        isOpened: false,
        isMarked: false,
      );
      b++;
    }

    final DateTime deadline = DateTime.now().add(difficulty.duration);
    return MinesweeperState._(cells, difficulty, deadline);
  }

  bool get isEmpty => _cells.none((c) => c.isMine);

  bool get isWon =>
      !isEmpty &&
      _cells.where((e) => e.isMine).every((e) => e.isMarked) &&
      _cells.none((c) => !c.isMine && !c.isOpened);

  int get marks => _cells.where((c) => c.isMarked).length;

  List<Cell> get openedMines => _cells.where((c) => c.isOpened && c.isMine).toList();

  bool get isLost => openedMines.isNotEmpty;

  bool get canInteract => isEmpty || !(isLost || isWon);

  Progress get progress {
    if (isEmpty) return NotStarted();
    if (isWon) return Won();

    final List<Cell> openedMines = this.openedMines;
    if (openedMines.isNotEmpty) {
      return Lost(
        openedMines.map((e) => e.coordinates).toList(),
        switch (openedMines.length) {
          1 => LostReason.openedMine,
          _ => LostReason.deadline,
        },
      );
    }

    return InProgress(marks, difficulty.mines);
  }

  Cell getCellAt({required int x, required int y}) {
    return _cells.firstWhere((c) => c.coordinates.x == x && c.coordinates.y == y);
  }

  MineNeighbors getMinesNear({required Cell cell}) {
    final int xMin = (cell.coordinates.x - 1).clamp(0, difficulty.size - 1);
    final int xMax = (cell.coordinates.x + 1).clamp(0, difficulty.size - 1);
    final int yMin = (cell.coordinates.y - 1).clamp(0, difficulty.size - 1);
    final int yMax = (cell.coordinates.y + 1).clamp(0, difficulty.size - 1);
    int result = 0;

    for (int x = xMin; x <= xMax; ++x) {
      for (int y = yMin; y <= yMax; ++y) {
        if (x == cell.coordinates.x && y == cell.coordinates.y) {
          continue;
        }
        final Cell interest = getCellAt(x: x, y: y);
        if (interest.isMine) {
          result++;
        }
      }
    }

    return MineNeighbors.fromCount(result);
  }

  MinesweeperState open(Cell cell) {
    if (!canInteract) return this;
    if (isEmpty) {
      final board = MinesweeperState.generate(difficulty: difficulty, except: cell.coordinates);
      return board.open(board.getCellAt(x: cell.coordinates.x, y: cell.coordinates.y));
    }
    final Set<Cell> cellsToOpen = _getCellsToOpen(seed: cell);

    final List<Cell> cells = _cells.toList();
    for (final cell in cellsToOpen) {
      if (cell.isOpened) continue;
      if (cell.isMarked) continue;
      final int index = cells.indexOf(cell);
      cells[index] = Cell(
        isMarked: cell.isMarked,
        coordinates: cell.coordinates,
        isMine: cell.isMine,
        isOpened: true,
      );
    }

    return MinesweeperState._(cells, difficulty, deadline);
  }

  MinesweeperState mark(Cell cell) {
    if (!canInteract || isEmpty) return this;
    if (cell.isOpened) return this;

    final List<Cell> cells = _cells
        .map(
          (e) => e == cell
              ? Cell(isMarked: !e.isMarked, coordinates: e.coordinates, isMine: e.isMine, isOpened: e.isOpened)
              : e,
        )
        .toList();

    return MinesweeperState._(cells, difficulty, deadline);
  }

  Set<Cell> _getCellsToOpen({required Cell? seed, Set<Cell>? result}) {
    final Set<Cell> r = result ?? {};
    if (seed == null) return r;

    final bool isAdded = r.add(seed);
    if (!isAdded) return r;

    if (getMinesNear(cell: seed).count == 0 && !seed.isMine) {
      _getCellsToOpen(seed: _centerLeftOf(seed), result: r);
      _getCellsToOpen(seed: _centerRightOf(seed), result: r);
      _getCellsToOpen(seed: _topLeftOf(seed), result: r);
      _getCellsToOpen(seed: _topRightOf(seed), result: r);
      _getCellsToOpen(seed: _topCenterOf(seed), result: r);
      _getCellsToOpen(seed: _bottomLeftOf(seed), result: r);
      _getCellsToOpen(seed: _bottomRightOf(seed), result: r);
      _getCellsToOpen(seed: _bottomCenterOf(seed), result: r);
    }
    return r;
  }

  Cell? _centerLeftOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.centerLeft);
    return result;
  }

  Cell? _centerRightOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.centerRight);
    return result;
  }

  Cell? _topLeftOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.topLeft);
    return result;
  }

  Cell? _topCenterOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.topCenter);
    return result;
  }

  Cell? _topRightOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.topRight);
    return result;
  }

  Cell? _bottomLeftOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.bottomLeft);
    return result;
  }

  Cell? _bottomCenterOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.bottomCenter);
    return result;
  }

  Cell? _bottomRightOf(Cell cell) {
    final Cell? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.bottomRight);
    return result;
  }

  MinesweeperState openAllMines() {
    final cells = _cells.toList().map((e) {
      if (e.isMine && !e.isOpened) {
        return Cell(isMarked: e.isMarked, coordinates: e.coordinates, isMine: e.isMine, isOpened: true);
      } else {
        return e;
      }
    }).toList();
    return MinesweeperState._(cells, difficulty, deadline);
  }
}
