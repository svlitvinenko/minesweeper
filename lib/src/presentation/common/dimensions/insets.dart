import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:minesweeper/src/presentation/common/dimensions/spaces.dart';

extension Insets on BuildContext {
  EdgeInsets get safe {
    final EdgeInsets viewPadding = MediaQuery.of(this).viewPadding;
    final EdgeInsets viewInsets = MediaQuery.of(this).viewInsets;
    return EdgeInsets.only(
      top: max(Spaces.mediumExtent, viewPadding.top),
      left: max(Spaces.mediumExtent, viewPadding.left),
      right: max(Spaces.mediumExtent, viewPadding.right),
      bottom: max(
        Spaces.mediumExtent,
        viewPadding.bottom - viewInsets.bottom + Spaces.mediumExtent,
      ),
    );
  }

  EdgeInsets get safeHorizontal {
    return EdgeInsets.only(
      left: safe.left,
      right: safe.right,
    );
  }

  EdgeInsets get safeVertical {
    return EdgeInsets.only(
      top: safe.top,
      bottom: safe.bottom,
    );
  }

  EdgeInsets get safeTop {
    return EdgeInsets.only(
      top: safe.top,
    );
  }

  EdgeInsets get safeLeft {
    return EdgeInsets.only(
      left: safe.left,
    );
  }

  EdgeInsets get safeRight {
    return EdgeInsets.only(
      right: safe.right,
    );
  }

  EdgeInsets get safeBottom {
    return EdgeInsets.only(
      bottom: safe.bottom,
    );
  }

  EdgeInsets get safeList {
    return safeHorizontal + safeBottom + const EdgeInsets.only(top: Spaces.mediumExtent);
  }
}
