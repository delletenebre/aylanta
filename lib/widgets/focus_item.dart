import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'dpad/dpad.dart';
import 'lists/vertical_list.dart';

class GlowItem extends HookWidget {
  final Widget child;

  const GlowItem({super.key, required this.child});

  @override
  Widget build(context) {
    final isFocused = useState(false);

    return Dpad(
      onFocusChange: (focused) {
        isFocused.value = focused;
      },
      onLeft: () {
        FocusScope.of(context).previousFocus();
      },
      onRight: () {
        FocusScope.of(context).nextFocus();
      },
      onUp: () {
        VerticalList.of(context)?.previousFocus();
      },
      onDown: () {
        VerticalList.of(context)?.nextFocus();
      },
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Container(
          color: isFocused.value ? Colors.red : Colors.grey,
          child: child,
        ),
      ),
    );
  }
}
