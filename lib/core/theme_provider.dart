import 'package:evently/core/colors/dark_colors.dart';
import 'package:evently/core/colors/light_colors.dart';
import 'package:evently/core/colors/main_colors.dart';
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;

  MainColors get colors=> themeMode== ThemeMode.light? LightColors(): DarkColors();

  toggleTheme() {
    themeMode == ThemeMode.light
        ? themeMode = ThemeMode.dark
        : themeMode = ThemeMode.light;
    notifyListeners();
  }
}
