import 'dart:math';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';

class Spacing extends StatelessWidget {
  const Spacing.semiSmall({super.key, this.times = 1}) : extent = Spaces.semiSmall;

  const Spacing.zero({super.key, this.times = 1}) : extent = Spaces.zero;
  const Spacing.micro({super.key, this.times = 1}) : extent = Spaces.micro;
  const Spacing.tiny({super.key, this.times = 1}) : extent = Spaces.tiny;
  const Spacing.small({super.key, this.times = 1}) : extent = Spaces.small;
  const Spacing.semiMedium({super.key, this.times = 1}) : extent = Spaces.semiMedium;
  const Spacing.medium({super.key, this.times = 1}) : extent = Spaces.medium;
  const Spacing.large({super.key, this.times = 1}) : extent = Spaces.large;
  const Spacing.extraLarge({super.key, this.times = 1}) : extent = Spaces.extraLarge;
  const Spacing.giant({super.key, this.times = 1}) : extent = Spaces.giant;
  const Spacing.infinity({super.key, this.times = 1}) : extent = Spaces.infinity;

  final Spaces extent;
  final int times;

  @override
  Widget build(final BuildContext context) {
    return Gap(
      extent.extent * times,
    );
  }
}

class SliverSpacing extends StatelessWidget {
  const SliverSpacing.zero({super.key, this.times = 1}) : extent = Spaces.zero;
  const SliverSpacing.micro({super.key, this.times = 1}) : extent = Spaces.micro;
  const SliverSpacing.tiny({super.key, this.times = 1}) : extent = Spaces.tiny;
  const SliverSpacing.semiSmall({super.key, this.times = 1}) : extent = Spaces.semiSmall;
  const SliverSpacing.small({super.key, this.times = 1}) : extent = Spaces.small;
  const SliverSpacing.semiMedium({super.key, this.times = 1}) : extent = Spaces.semiMedium;
  const SliverSpacing.medium({super.key, this.times = 1}) : extent = Spaces.medium;
  const SliverSpacing.large({super.key, this.times = 1}) : extent = Spaces.large;
  const SliverSpacing.extraLarge({super.key, this.times = 1}) : extent = Spaces.extraLarge;
  const SliverSpacing.giant({super.key, this.times = 1}) : extent = Spaces.giant;
  const SliverSpacing.infinity({super.key, this.times = 1}) : extent = Spaces.infinity;
  final Spaces extent;
  final int times;

  @override
  Widget build(final BuildContext context) {
    return SliverGap(extent.extent * times);
  }
}

class DSSafeTop extends StatelessWidget {
  const DSSafeTop({super.key});

  @override
  Widget build(final BuildContext context) {
    final EdgeInsets padding = MediaQuery.viewPaddingOf(context);
    final double top = max(Spaces.mediumExtent, padding.top);
    return SizedBox(height: top);
  }
}

class DSSliverSafeTop extends StatelessWidget {
  const DSSliverSafeTop({super.key});

  @override
  Widget build(final BuildContext context) {
    final EdgeInsets padding = MediaQuery.paddingOf(context);
    final double top = max(Spaces.mediumExtent, padding.top);
    return SliverToBoxAdapter(child: SizedBox(height: top));
  }
}

class DSSafeBottom extends StatelessWidget {
  const DSSafeBottom({super.key});

  @override
  Widget build(final BuildContext context) {
    final EdgeInsets padding = MediaQuery.viewPaddingOf(context);
    final double bottom = max(Spaces.mediumExtent, padding.bottom);
    return SizedBox(height: bottom);
  }
}

class DSSafeLeft extends StatelessWidget {
  const DSSafeLeft({super.key});

  @override
  Widget build(final BuildContext context) {
    final EdgeInsets padding = MediaQuery.viewPaddingOf(context);
    final double left = max(Spaces.mediumExtent, padding.left);
    return SizedBox(width: left);
  }
}

class DSSafeRight extends StatelessWidget {
  const DSSafeRight({super.key});

  @override
  Widget build(final BuildContext context) {
    final EdgeInsets padding = MediaQuery.viewPaddingOf(context);
    final double right = max(Spaces.mediumExtent, padding.right);
    return SizedBox(width: right);
  }
}
