import 'package:flutter/widgets.dart';

class MainStyles {

  static TextStyle labelLarge(Color color) {
    return TextStyle(color: color, fontSize: 22);
  }

  static TextStyle bodySmall(Color color) {
    return TextStyle(color: color, fontSize: 16,fontWeight: FontWeight.w500);
  }

  static TextStyle titleMedium(Color color) {
    return TextStyle(color: color, fontSize: 20,fontWeight: FontWeight.w500);
  }

  static TextStyle titleLarge(Color color) {
    return TextStyle(color: color, fontSize: 20,fontWeight: FontWeight.bold);
  }
}
