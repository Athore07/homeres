import 'package:flutter/material.dart';
import '../constants/app_color.dart';
import '../constants/app_strings.dart';

class AppTheme {
  // Light theme can be defined here
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColor.primary,
    hintColor: AppColor.error,
    scaffoldBackgroundColor: AppColor.background,
    fontFamily: AppStrings.fontFamily,
    //appBar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.primary,
      iconTheme: IconThemeData(color: AppColor.onPrimary),
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColor.onPrimary,
      ),
    ),
    //elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primary,
        foregroundColor: AppColor.onPrimary,
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    //textbutton theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primary,
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    ),
    //input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.primary),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.primary),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.error),
      ),
      labelStyle: TextStyle(color: AppColor.primary),
      hintStyle: TextStyle(color: AppColor.lightGray),
    ),
    //text theme
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColor.onBackground,
      ),
      titleMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColor.onBackground,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: AppColor.onBackground),
      bodyMedium: TextStyle(fontSize: 14, color: AppColor.onBackground),
      bodySmall: TextStyle(fontSize: 12, color: AppColor.onBackground),
    ),
  );

  //Dark theme can be added similarly
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColor.primaryVariant,
    scaffoldBackgroundColor: AppColor.darkGray,
    hintColor: AppColor.error,
    fontFamily: AppStrings.fontFamily,
    //appBar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.primaryVariant,
      iconTheme: IconThemeData(color: AppColor.onPrimary),
      titleTextStyle: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColor.onPrimary,
      ),
    ),
    //elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primaryVariant,
        foregroundColor: AppColor.onPrimary,
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    //textbutton theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        backgroundColor: AppColor.primaryVariant,
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
    ),
    //input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.primaryVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.primaryVariant),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColor.error),
      ),
      labelStyle: TextStyle(color: AppColor.primaryVariant),
      hintStyle: TextStyle(color: AppColor.lightGray),
    ),
    //text theme
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColor.onBackground,
      ),
      titleMedium: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColor.onBackground,
      ),
      bodyLarge: TextStyle(fontSize: 16, color: AppColor.onBackground),
      bodyMedium: TextStyle(fontSize: 14, color: AppColor.onBackground),
      bodySmall: TextStyle(fontSize: 12, color: AppColor.onBackground),
    ),
  );
}
