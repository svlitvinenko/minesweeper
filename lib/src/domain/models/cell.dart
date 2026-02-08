import 'package:minesweeper/src/domain/models/coordinates.dart';

/// A Minesweeper board tile.
final class Cell {
  /// Grid position.
  final Coordinates coordinates;

  /// True if it contains a mine.
  final bool isMine;

  /// True if revealed.
  final bool isOpened;

  /// True if flagged by the player.
  final bool isMarked;

  /// Creates a `Cell`.
  Cell({
    required this.isMarked,
    required this.coordinates,
    required this.isMine,
    required this.isOpened,
  });
}
