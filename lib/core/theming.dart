import 'package:evently/core/colors/dark_colors.dart';
import 'package:evently/core/colors/light_colors.dart';
import 'package:evently/core/colors/main_colors.dart';
import 'package:evently/core/main_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

MainColors lightColors = LightColors();
MainColors darkColors = DarkColors();

class Theming {
  static ThemeData lightTheme() {
    return ThemeData(
      scaffoldBackgroundColor: lightColors.background,
      textTheme: TextTheme(
        titleLarge: MainStyles.titleLarge(lightColors.primary),
        bodySmall: MainStyles.bodySmall(lightColors.secondry),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16),
          backgroundColor: lightColors.primary,
          foregroundColor: lightColors.buttons,
          textStyle: MainStyles.titleMedium(lightColors.buttons),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      toggleButtonsTheme: ToggleButtonsThemeData(
        borderRadius: BorderRadius.circular(30),
        borderWidth: 2,
        borderColor: lightColors.primary,
        selectedBorderColor: lightColors.primary,
        fillColor: lightColors.primary,
        selectedColor: lightColors.background,
        color: lightColors.primary,
        constraints: BoxConstraints(minHeight: 30, minWidth: 44),
      ),
      inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: lightColors.fields,
        suffixIconColor: lightColors.fields,
        errorStyle: TextStyle(fontSize: 12.sp),
        hintStyle: MainStyles.bodySmall(lightColors.fields),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: lightColors.fields),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: lightColors.fields),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: lightColors.fields),
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      scaffoldBackgroundColor: darkColors.background,
      textTheme: TextTheme(
        titleLarge: MainStyles.titleLarge(darkColors.primary),
        bodySmall: MainStyles.bodySmall(darkColors.secondry),
      ),
    );
  }
}
