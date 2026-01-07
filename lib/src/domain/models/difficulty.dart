enum Difficulty {
  monkey(size: 10, bombs: 5, duration: Duration(seconds: 10)),
  easy(size: 10, bombs: 10, duration: Duration(minutes: 3)),
  medium(size: 15, bombs: 20, duration: Duration(minutes: 4)),
  hard(size: 20, bombs: 40, duration: Duration(minutes: 5)),
  hell(size: 20, bombs: 60, duration: Duration(minutes: 6));

  final int size;
  final int bombs;
  final Duration duration;

  const Difficulty({
    required this.size,
    required this.bombs,
    required this.duration,
  });
}
