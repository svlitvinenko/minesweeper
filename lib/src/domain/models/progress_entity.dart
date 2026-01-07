import 'package:minesweeper/src/domain/models/coordinates_entity.dart';

sealed class ProgressEntity {
  const ProgressEntity();
}

final class NotStarted extends ProgressEntity {
  const NotStarted();
}

final class Lost extends ProgressEntity {
  final CoordinatesEntity coordinates;
  const Lost(this.coordinates);
}

final class Won extends ProgressEntity {
  const Won();
}

final class Progress extends ProgressEntity {
  const Progress(this.marks, this.bombsTotal);

  final int marks;
  final int bombsTotal;
}
