enum Difficulty {
  monkey(size: 10, bombs: 5),
  easy(size: 10, bombs: 10),
  medium(size: 15, bombs: 20),
  hard(size: 20, bombs: 40),
  hell(size: 20, bombs: 60);

  final int size;
  final int bombs;

  const Difficulty({required this.size, required this.bombs});
}
