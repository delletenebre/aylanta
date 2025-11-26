import 'package:flutter/services.dart';

class KeyEvents {
  static final keyboard = HardwareKeyboard.instance;
  static bool get select =>
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.enter) ||
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.numpadEnter) ||
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.select);

  static bool get escape =>
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.escape) ||
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.backspace);
  //      ||
  // HardwareKeyboard.instance.isLogicalKeyPressed(LogicalKeyboardKey.goBack);

  static bool get space =>
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.space);

  static bool get down =>
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.arrowDown);

  static bool get up =>
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.arrowUp);

  static bool get left =>
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.arrowLeft);

  static bool get right =>
      keyboard.isLogicalKeyPressed(LogicalKeyboardKey.arrowRight);
}
