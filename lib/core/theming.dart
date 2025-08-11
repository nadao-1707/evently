import 'package:evently/core/colors/dark_colors.dart';
import 'package:evently/core/colors/light_colors.dart';
import 'package:evently/core/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

MainColors lightColors = LightColors();
MainColors darkColors = DarkColors();

class Theming {
  static ThemeData lightTheme() {
    return ThemeData(
      scaffoldBackgroundColor: lightColors.background,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          backgroundColor: lightColors.primary,
          foregroundColor: lightColors.buttons,
          textStyle: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w500,
            color: lightColors.buttons,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
      toggleButtonsTheme: ToggleButtonsThemeData(
        borderRadius: BorderRadius.circular(30.r),
        borderWidth: 2.w,
        borderColor: lightColors.primary,
        selectedBorderColor: lightColors.primary,
        fillColor: lightColors.primary,
        selectedColor: lightColors.background,
        color: lightColors.primary,
        constraints: BoxConstraints(minHeight: 30.h, minWidth: 44.w),
      ),
      inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: lightColors.fields,
        suffixIconColor: lightColors.fields,
        hintStyle: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w500,color: lightColors.fields),
        errorStyle: TextStyle(fontSize: 12.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: lightColors.fields),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: lightColors.fields),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: lightColors.fields),
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      scaffoldBackgroundColor: darkColors.background,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16.h),
          backgroundColor: darkColors.primary,
          foregroundColor: darkColors.buttons,
          textStyle: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w500,
            color: darkColors.buttons,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
      toggleButtonsTheme: ToggleButtonsThemeData(
        borderRadius: BorderRadius.circular(30.r),
        borderWidth: 2.w,
        borderColor: darkColors.primary,
        selectedBorderColor: darkColors.primary,
        fillColor: darkColors.primary,
        selectedColor: darkColors.background,
        color: darkColors.primary,
        constraints: BoxConstraints(minHeight: 30.h, minWidth: 44.w),
      ),
      inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: darkColors.fields,
        suffixIconColor: darkColors.fields,
        hintStyle: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w500,color: darkColors.fields),
        errorStyle: TextStyle(fontSize: 12.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: darkColors.fields),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: darkColors.fields),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide(color: darkColors.fields),
        ),
      ),
    );
  }
}
