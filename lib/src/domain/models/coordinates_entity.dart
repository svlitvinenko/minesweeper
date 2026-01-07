final class CoordinatesEntity {
  final int x;
  final int y;

  CoordinatesEntity({required this.x, required this.y});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is CoordinatesEntity && other.x == x && other.y == y;
  }

  @override
  int get hashCode => x.hashCode ^ y.hashCode;

  CoordinatesEntity get topLeft => CoordinatesEntity(x: x - 1, y: y - 1);
  CoordinatesEntity get topCenter => CoordinatesEntity(x: x, y: y - 1);
  CoordinatesEntity get topRight => CoordinatesEntity(x: x + 1, y: y - 1);
  CoordinatesEntity get bottomLeft => CoordinatesEntity(x: x - 1, y: y + 1);
  CoordinatesEntity get bottomCenter => CoordinatesEntity(x: x, y: y + 1);
  CoordinatesEntity get bottomRight => CoordinatesEntity(x: x + 1, y: y + 1);
  CoordinatesEntity get centerLeft => CoordinatesEntity(x: x - 1, y: y);
  CoordinatesEntity get centerRight => CoordinatesEntity(x: x + 1, y: y);
}
