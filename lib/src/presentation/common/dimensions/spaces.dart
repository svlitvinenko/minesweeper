enum Spaces {
  zero(extent: zeroExtent),
  micro(extent: microExtent),
  tiny(extent: tinyExtent),
  semiSmall(extent: semiSmallExtent),
  small(extent: smallExtent),
  semiMedium(extent: semiMediumExtent),
  medium(extent: mediumExtent),
  large(extent: largeExtent),
  extraLarge(extent: extraLargeExtent),
  giant(extent: giantExtent),
  infinity(extent: infinityExtent);

  const Spaces({required this.extent});

  final double extent;

  static const double zeroExtent = 0;
  static const double microExtent = 2;
  static const double tinyExtent = 4;
  static const double semiSmallExtent = 6;
  static const double smallExtent = 8;
  static const double semiMediumExtent = 12;
  static const double mediumExtent = 16;
  static const double largeExtent = 20;
  static const double extraLargeExtent = 24;
  static const double giantExtent = 32;
  static const double infinityExtent = double.infinity;

  double times(final double times) => extent * times;
}
