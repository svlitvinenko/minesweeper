/// Defines preset difficulty levels for a Minesweeper game.
///
/// Each difficulty configures a square board size (`size`), the number
/// of mines placed on the board (`mines`), and `duration` until explosion.
enum Difficulty {
  /// Very small, very easy board intended for extremely quick plays.
  /// It's not an easy one despite the name - it's more of a "sandbox" for
  /// testing and learning the game mechanics.
  ///
  /// - size: 10
  /// - mines: 5
  /// - duration: 20 seconds
  monkey(size: 10, mines: 5, duration: Duration(seconds: 20)),

  /// Beginner difficulty with a small board and few mines.
  ///
  /// - size: 10
  /// - mines: 10
  /// - duration: 2 minutes
  easy(size: 10, mines: 10, duration: Duration(minutes: 2)),

  /// Standard middle difficulty with a larger board and moderate mines.
  ///
  /// - size: 15
  /// - mines: 20
  /// - duration: 3 minutes
  medium(size: 15, mines: 20, duration: Duration(minutes: 3)),

  /// Challenging difficulty with a large board and many mines.
  ///
  /// - size: 20
  /// - mines: 40
  /// - duration: 5 minutes
  hard(size: 20, mines: 40, duration: Duration(minutes: 5)),

  /// Very hard difficulty for experienced players.
  ///
  /// - size: 20
  /// - mines: 60
  /// - duration: 6 minutes
  hell(size: 20, mines: 60, duration: Duration(minutes: 6));

  /// The length of one side of the square board (in tiles).
  final int size;

  /// Total number of mines placed on the board for this difficulty.
  final int mines;

  /// Time limit for completing the game at this difficulty level.
  final Duration duration;

  /// Creates a difficulty preset.
  const Difficulty({
    required this.size,
    required this.mines,
    required this.duration,
  });
}
