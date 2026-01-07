import 'package:minesweeper/src/domain/models/coordinates_entity.dart';

final class CellEntity {
  final CoordinatesEntity coordinates;
  final bool isBomb;
  final bool isOpened;
  final bool isMarked;

  CellEntity({
    required this.isMarked,
    required this.coordinates,
    required this.isBomb,
    required this.isOpened,
  });

  
}
