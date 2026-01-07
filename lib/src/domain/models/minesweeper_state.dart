import 'dart:math';

import 'package:collection/collection.dart';
import 'package:minesweeper/src/domain/models/bomb_neighbors.dart';
import 'package:minesweeper/src/domain/models/cell_entity.dart';
import 'package:minesweeper/src/domain/models/coordinates_entity.dart';
import 'package:minesweeper/src/domain/models/difficulty.dart';
import 'package:minesweeper/src/domain/models/progress_entity.dart';

final class MinesweeperState {
  static final Random _kRandom = Random.secure();
  final List<CellEntity> _cells;
  final Difficulty difficulty;
  final DateTime? deadline;

  MinesweeperState._(List<CellEntity> cells, this.difficulty, this.deadline) : _cells = cells;

  factory MinesweeperState.empty({required Difficulty difficulty}) {
    final List<CellEntity> cells = List.generate(
      difficulty.size,
      (y) => List.generate(
        difficulty.size,
        (x) => CellEntity(
          coordinates: CoordinatesEntity(x: x, y: y),
          isBomb: false,
          isOpened: false,
          isMarked: false,
        ),
      ),
    ).expand((e) => e).toList();

    return MinesweeperState._(cells, difficulty, null);
  }

  factory MinesweeperState.generate({required Difficulty difficulty, CoordinatesEntity? except}) {
    final List<CellEntity> cells = List.generate(
      difficulty.size,
      (y) => List.generate(
        difficulty.size,
        (x) => CellEntity(
          coordinates: CoordinatesEntity(x: x, y: y),
          isBomb: false,
          isOpened: false,
          isMarked: false,
        ),
      ),
    ).expand((e) => e).toList();

    for (int b = 0; b < difficulty.bombs;) {
      final int x = _kRandom.nextInt(difficulty.size);
      final int y = _kRandom.nextInt(difficulty.size);
      final CellEntity at = cells.firstWhere((c) => c.coordinates.x == x && c.coordinates.y == y);

      if (except?.x == x && except?.y == y) continue;
      if (at.isBomb) continue;

      final int indexOf = cells.indexOf(at);
      cells[indexOf] = CellEntity(
        coordinates: CoordinatesEntity(x: x, y: y),
        isBomb: true,
        isOpened: false,
        isMarked: false,
      );
      b++;
    }

    final DateTime deadline = DateTime.now().add(difficulty.duration);
    return MinesweeperState._(cells, difficulty, deadline);
  }

  bool get isEmpty => _cells.none((c) => c.isBomb);

  bool get isWon =>
      !isEmpty &&
      _cells.where((e) => e.isBomb).every((e) => e.isMarked) &&
      _cells.none((c) => !c.isBomb && !c.isOpened);

  int get marks => _cells.where((c) => c.isMarked).length;

  List<CellEntity> get openedBombs => _cells.where((c) => c.isOpened && c.isBomb).toList();

  bool get isLost => openedBombs.isNotEmpty;

  bool get canInteract => isEmpty || !(isLost || isWon);

  ProgressEntity get progress {
    if (isEmpty) return NotStarted();
    if (isWon) return Won();

    final List<CellEntity> openedBombs = this.openedBombs;
    if (openedBombs.isNotEmpty) {
      return Lost(
        openedBombs.map((e) => e.coordinates).toList(),
        switch (openedBombs.length) {
          1 => LostReason.openedBomb,
          _ => LostReason.deadline,
        },
      );
    }

    return Progress(marks, difficulty.bombs);
  }

  CellEntity getCellAt({required int x, required int y}) {
    return _cells.firstWhere((c) => c.coordinates.x == x && c.coordinates.y == y);
  }

  BombNeighbors getBombsNear({required CellEntity cell}) {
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
        final CellEntity interest = getCellAt(x: x, y: y);
        if (interest.isBomb) {
          result++;
        }
      }
    }

    return BombNeighbors.fromCount(result);
  }

  MinesweeperState open(CellEntity cell) {
    if (!canInteract) return this;
    if (isEmpty) {
      final board = MinesweeperState.generate(difficulty: difficulty, except: cell.coordinates);
      return board.open(board.getCellAt(x: cell.coordinates.x, y: cell.coordinates.y));
    }
    final Set<CellEntity> cellsToOpen = _getCellsToOpen(seed: cell);

    final List<CellEntity> cells = _cells.toList();
    for (final cell in cellsToOpen) {
      if (cell.isOpened) continue;
      if (cell.isMarked) continue;
      final int index = cells.indexOf(cell);
      cells[index] = CellEntity(
        isMarked: cell.isMarked,
        coordinates: cell.coordinates,
        isBomb: cell.isBomb,
        isOpened: true,
      );
    }

    return MinesweeperState._(cells, difficulty, deadline);
  }

  MinesweeperState mark(CellEntity cell) {
    if (!canInteract || isEmpty) return this;
    if (cell.isOpened) return this;

    final List<CellEntity> cells = _cells
        .map(
          (e) => e == cell
              ? CellEntity(isMarked: !e.isMarked, coordinates: e.coordinates, isBomb: e.isBomb, isOpened: e.isOpened)
              : e,
        )
        .toList();

    return MinesweeperState._(cells, difficulty, deadline);
  }

  Set<CellEntity> _getCellsToOpen({required CellEntity? seed, Set<CellEntity>? result}) {
    final Set<CellEntity> r = result ?? {};
    if (seed == null) return r;

    final bool isAdded = r.add(seed);
    if (!isAdded) return r;

    if (getBombsNear(cell: seed).count == 0 && !seed.isBomb) {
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

  CellEntity? _centerLeftOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.centerLeft);
    return result;
  }

  CellEntity? _centerRightOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.centerRight);
    return result;
  }

  CellEntity? _topLeftOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.topLeft);
    return result;
  }

  CellEntity? _topCenterOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.topCenter);
    return result;
  }

  CellEntity? _topRightOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.topRight);
    return result;
  }

  CellEntity? _bottomLeftOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.bottomLeft);
    return result;
  }

  CellEntity? _bottomCenterOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.bottomCenter);
    return result;
  }

  CellEntity? _bottomRightOf(CellEntity cell) {
    final CellEntity? result = _cells.firstWhereOrNull((e) => e.coordinates == cell.coordinates.bottomRight);
    return result;
  }

  MinesweeperState openAllBombs() {
    final cells = _cells.toList().map((e) {
      if (e.isBomb && !e.isOpened) {
        return CellEntity(isMarked: e.isMarked, coordinates: e.coordinates, isBomb: e.isBomb, isOpened: true);
      } else {
        return e;
      }
    }).toList();
    return MinesweeperState._(cells, difficulty, deadline);
  }
}
