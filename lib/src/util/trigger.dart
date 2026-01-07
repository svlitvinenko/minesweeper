import 'dart:async';

import 'package:flutter/foundation.dart';

/// A [ChangeNotifier] that exposes its [notifyListeners] method publicly
/// as [trigger].
///
/// For example, it can be used to trigger a short animation or UI effect
/// from a separate piece of logic.
final class Trigger extends ChangeNotifier {
  /// Triggers a notification to all registered listeners.
  ///
  /// This is a public alias for [notifyListeners].
  void trigger() {
    notifyListeners();
  }

  /// Returns a [Future] that completes the next time [trigger] is called.
  ///
  /// This can be used to await a specific event or signal from this notifier.
  /// The listener is automatically removed after the future completes.
  Future<void> waitForTrigger() async {
    final Completer completer = Completer();

    void onTriggered() {
      completer.complete();
    }

    addListener(onTriggered);
    await completer.future;
    removeListener(onTriggered);
  }
}
