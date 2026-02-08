enum MineNeighbors {
  zero(count: 0),
  one(count: 1),
  two(count: 2),
  three(count: 3),
  four(count: 4),
  five(count: 5),
  six(count: 6),
  seven(count: 7),
  eight(count: 8);

  final int count;

  const MineNeighbors({required this.count});

  static MineNeighbors fromCount(int count) {
    final int c = count.clamp(zero.count, eight.count);
    final MineNeighbors result = MineNeighbors.values.firstWhere((e) => e.count == c);
    return result;
  }
}
