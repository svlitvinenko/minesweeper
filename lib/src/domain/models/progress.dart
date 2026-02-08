import 'package:minesweeper/src/domain/models/coordinates.dart';

/// Represents the current progress state of a Minesweeper game.
///
/// This sealed class models the finite set of possible game progress
/// variants: not started, in progress, won, or lost.
sealed class Progress {
  /// Const constructor for subclasses.
  const Progress();
}

/// The game has not been started yet.
///
/// Use this state to represent an untouched board prior to the first move.
final class NotStarted extends Progress {
  /// Creates a [NotStarted] progress state.
  const NotStarted();
}

/// The game ended in a loss.
///
/// Contains information about the relevant coordinates (for example,
/// the mine(s) that were revealed or otherwise involved) and the
/// reason the game was lost.
final class Lost extends Progress {
  /// Creates a [Lost] progress state.
  ///
  /// [coordinates] is a list of board coordinates related to the loss
  /// (for example the location(s) of detonated mines). [reason] indicates
  /// the specific cause of the loss.
  const Lost(this.coordinates, this.reason);

  /// Coordinates relevant to the loss (e.g. detonated mine positions).
  final List<Coordinates> coordinates;

  /// The reason why the game was lost.
  final LostReason reason;
}

/// The game was won.
///
/// Use this state to indicate the player successfully cleared the board
/// (or otherwise satisfied the win condition).
final class Won extends Progress {
  /// Creates a [Won] progress state.
  const Won();
}

/// The game is in progress.
///
/// Contains the number of flags/marks currently placed by the player and
/// the total number of mines configured for the current board.
final class InProgress extends Progress {
  /// Creates a [InProgress] state.
  ///
  /// [marks] is the current count of flagged/marked tiles.
  /// [minesTotal] is the total number of mines on the board.
  const InProgress(this.marks, this.minesTotal);

  /// Number of tiles currently marked/flagged by the player.
  final int marks;

  /// Total number of mines placed on the board for this game.
  final int minesTotal;
}

/// Describes why a game was lost.
enum LostReason {
  /// The player opened a tile containing a mine.
  openedMine,

  /// The player lost because a time/deadline limit was reached.
  deadline,
}
