import 'dart:ui' show Color;

/// The Material colors the tests use, so the tests don't need to import
/// `package:flutter/material.dart` (deprecated since Flutter 3.47).
abstract final class TestColors {
  static const black = Color(0xFF000000);
  static const blue = Color(0xFF2196F3);
  static const green = Color(0xFF4CAF50);
  static const grey = Color(0xFF9E9E9E);
  static const red = Color(0xFFF44336);
}
