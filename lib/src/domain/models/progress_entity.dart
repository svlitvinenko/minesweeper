import 'package:minesweeper/src/domain/models/coordinates_entity.dart';

sealed class ProgressEntity {
  const ProgressEntity();
}

final class NotStarted extends ProgressEntity {
  const NotStarted();
}

final class Lost extends ProgressEntity {
  final List<CoordinatesEntity> coordinates;
  final LostReason reason;

  const Lost(this.coordinates, this.reason);
}

final class Won extends ProgressEntity {
  const Won();
}

final class Progress extends ProgressEntity {
  const Progress(this.marks, this.bombsTotal);

  final int marks;
  final int bombsTotal;
}

enum LostReason {
  openedBomb,
  deadline,
}
