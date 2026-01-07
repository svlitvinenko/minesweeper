import 'package:flutter/widgets.dart';
import 'package:minesweeper/src/presentation/common/dimensions/insets.dart';

class DSTrailingSpace extends StatelessWidget {
  const DSTrailingSpace({
    super.key,
  });

  @override
  Widget build(final BuildContext context) {
    return SizedBox(height: context.safe.bottom);
  }
}

class DSSliverTrailingSpace extends StatelessWidget {
  const DSSliverTrailingSpace({
    super.key,
  });

  @override
  Widget build(final BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(height: context.safe.bottom),
    );
  }
}
