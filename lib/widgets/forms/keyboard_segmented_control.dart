import 'package:custom_sliding_segmented_control/custom_sliding_segmented_control.dart';
import 'package:flutter/material.dart';

import '../dpad/dpad.dart';
import '../frosted_glass_container.dart';

const _kPadding = EdgeInsets.all(2.0);

const _kAnimationDuration = Duration(milliseconds: 300);

class KeyboardSegmentedControl<T> extends StatefulWidget {
  final Map<T, Widget> values;
  final T? initialSelectedValue;
  final void Function(T value) onValueChanged;
  final double cornerRadius;
  final double thumbRadius;
  final double height;
  final Color? backgroundColor;

  const KeyboardSegmentedControl({
    super.key,
    required this.values,
    this.initialSelectedValue,
    required this.onValueChanged,
    this.cornerRadius = 9.0,
    this.thumbRadius = 7.0,
    this.height = 28.0,
    this.backgroundColor,
  });

  @override
  State<KeyboardSegmentedControl<T>> createState() =>
      _KeyboardSegmentedControlState<T>();
}

class _KeyboardSegmentedControlState<T>
    extends State<KeyboardSegmentedControl<T>> {
  Set<WidgetState> widgetState = {};
  late final CustomSegmentedController<T> controller;
  int selectedIndex = 0;
  bool focused = false;

  @override
  void initState() {
    controller = CustomSegmentedController(
      value: widget.initialSelectedValue ?? widget.values.keys.first,
    );
    selectedIndex = widget.values.keys.toList().indexOf(controller.value as T);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    final theme = Theme.of(context);
    final style = theme.filledButtonTheme.style;

    return Dpad(
      onFocusChange: (hasFocus) {
        setState(() {
          focused = hasFocus;
        });
      },
      onLeft: () {
        /// переходим к предыдущему элементу в списке
        if (selectedIndex > 0) {
          setState(() {
            selectedIndex--;
            controller.value = widget.values.keys.elementAt(selectedIndex);
          });
        }
      },
      onRight: () {
        /// переходим к следующему элементу в списке
        if (selectedIndex < widget.values.length - 1) {
          setState(() {
            selectedIndex++;
            controller.value = widget.values.keys.elementAt(selectedIndex);
          });
        }
      },
      onDown: () {
        FocusManager.instance.primaryFocus?.focusInDirection(
          TraversalDirection.down,
        );
        //FocusScope.of(context).focusInDirection(TraversalDirection.down);
      },
      // onKeyEvent: (node, event) {

      //   if (Keyboard.up) {
      //     FocusScope.of(context).focusInDirection(TraversalDirection.up);
      //     return KeyEventResult.ignored;
      //   }

      //   if (Keyboard.down) {
      //     FocusManager.instance.primaryFocus?.focusInDirection(
      //       TraversalDirection.down,
      //     );
      //     FocusScope.of(context).focusInDirection(TraversalDirection.down);
      //     return KeyEventResult.ignored;
      //   }

      //   return KeyEventResult.ignored;
      // },
      child: FrostedGlassContainer(
        padding: EdgeInsets.zero,
        borderRadius: BorderRadius.all(
          Radius.circular(widget.cornerRadius),
        ).topLeft.x,
        color: widget.backgroundColor ?? style?.backgroundColor?.resolve({}),
        child: CustomSlidingSegmentedControl<T>(
          controller: controller,
          height: widget.height,
          innerPadding: _kPadding,
          duration: _kAnimationDuration,
          curve: Curves.ease,
          initialValue: controller.value,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(
              Radius.circular(widget.cornerRadius),
            ),
          ),
          thumbDecoration: BoxDecoration(
            color: focused ? Color(0x80D0D1D3) : Color(0x00D0D1D3),
            borderRadius: BorderRadius.all(Radius.circular(widget.thumbRadius)),
          ),
          padding: 20.0,
          onValueChanged: (value) {
            setState(() {
              selectedIndex = widget.values.keys.toList().indexOf(value);
            });

            widget.onValueChanged.call(value);
          },
          customSegmentSettings: CustomSegmentSettings(
            overlayColor: WidgetStateProperty.all(Colors.transparent),
          ),
          children: widget.values.map((key, child) {
            Color? color = Color(0xffbababa);

            if (controller.value == key) {
              if (focused) {
                color = Colors.white;
              } else {
                color = Colors.white;
              }
            }
            return MapEntry(
              key,
              AnimatedDefaultTextStyle(
                duration: _kAnimationDuration,
                style: TextStyle(color: color),
                child: child,
              ),
            );
          }),
        ),
      ),
    );
  }
}
