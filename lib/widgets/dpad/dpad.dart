import 'package:flutter/material.dart';

import 'key_events.dart';

class Dpad extends StatelessWidget {
  final void Function(bool)? onFocusChange;
  final void Function()? onLeft;
  final void Function()? onRight;
  final void Function()? onUp;
  final void Function()? onDown;
  final void Function()? onSelect;
  final void Function()? onBack;
  final Widget child;

  const Dpad({
    super.key,
    this.onFocusChange,
    this.onLeft,
    this.onRight,
    this.onUp,
    this.onDown,
    this.onSelect,
    this.onBack,
    required this.child,
  });

  @override
  Widget build(context) {
    return Focus(
      onFocusChange: onFocusChange,
      onKeyEvent: (node, event) {
        if (KeyEvents.left) {
          onLeft?.call();
          return KeyEventResult.handled;
        }

        if (KeyEvents.right) {
          onRight?.call();
          return KeyEventResult.handled;
        }

        if (KeyEvents.up) {
          onUp?.call();
          return KeyEventResult.handled;
        }

        if (KeyEvents.down) {
          onDown?.call();
          return KeyEventResult.handled;
        }

        if (KeyEvents.select) {
          onSelect?.call();
          return KeyEventResult.handled;
        }

        if (KeyEvents.escape) {
          onBack?.call();
          return KeyEventResult.handled;
        }

        return KeyEventResult.ignored;
      },
      child: child,
    );
  }
}
