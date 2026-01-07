import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

enum InterfaceScales {
  compact(minWidth: 0.0, minHeight: 0.0),
  medium(minWidth: 600.0, minHeight: 441.0),
  large(minWidth: 840.0, minHeight: 600.0),
  extraLarge(minWidth: 1200.0, minHeight: 840.0);

  final double minWidth;
  final double minHeight;

  const InterfaceScales({
    required this.minWidth,
    required this.minHeight,
  });

  InterfaceScales get previous => switch (this) {
    InterfaceScales.compact => InterfaceScales.compact,
    InterfaceScales.medium => InterfaceScales.compact,
    InterfaceScales.large => InterfaceScales.medium,
    InterfaceScales.extraLarge => InterfaceScales.large,
  };

  static InterfaceScales suitableFor({required Size size}) {
    final InterfaceScales byWidth =
        InterfaceScales.values.reversed.firstWhereOrNull(
          (scale) => size.width >= scale.minWidth,
        ) ??
        InterfaceScales.compact;
    final InterfaceScales byHeight =
        InterfaceScales.values.reversed.firstWhereOrNull(
          (scale) => size.height >= scale.minHeight,
        ) ??
        InterfaceScales.compact;
    final InterfaceScales result =
        minBy(
          [byWidth, byHeight],
          (scale) => InterfaceScales.values.indexOf(scale),
        ) ??
        InterfaceScales.compact;

    return result;
  }

  static InterfaceScales byDevice() {
    final Size size = MediaQueryData.fromView(PlatformDispatcher.instance.views.first).size;
    return suitableFor(size: size);
  }

  bool operator <(InterfaceScales other) => index < other.index;
  bool operator <=(InterfaceScales other) => index <= other.index;
  bool operator >(InterfaceScales other) => index > other.index;
  bool operator >=(InterfaceScales other) => index >= other.index;
}
