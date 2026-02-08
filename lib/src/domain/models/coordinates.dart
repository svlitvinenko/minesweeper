final class Coordinates {
  final int x;
  final int y;

  Coordinates({required this.x, required this.y});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Coordinates && other.x == x && other.y == y;
  }

  @override
  int get hashCode => x.hashCode ^ y.hashCode;

  Coordinates get topLeft => Coordinates(x: x - 1, y: y - 1);
  Coordinates get topCenter => Coordinates(x: x, y: y - 1);
  Coordinates get topRight => Coordinates(x: x + 1, y: y - 1);
  Coordinates get bottomLeft => Coordinates(x: x - 1, y: y + 1);
  Coordinates get bottomCenter => Coordinates(x: x, y: y + 1);
  Coordinates get bottomRight => Coordinates(x: x + 1, y: y + 1);
  Coordinates get centerLeft => Coordinates(x: x - 1, y: y);
  Coordinates get centerRight => Coordinates(x: x + 1, y: y);
}
