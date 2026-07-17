import 'package:flutter/material.dart';
import 'package:flutter_clean_template/core/constants/app_constants.dart';
import 'package:flutter_clean_template/core/theme/app_colors.dart';

class AppThemes {
  static ThemeData get lightThemeData => ThemeData(
    primarySwatch: AppColors.primarySwatch,
    primaryColor: AppColors.primary,
    primaryColorDark: AppColors.primaryDark,
    brightness: Brightness.light,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.white,
    appBarTheme: AppBarTheme(backgroundColor: AppColors.white),
    dividerTheme: const DividerThemeData(
      color: AppColors.dividerColor,
      thickness: 1,
      space: 1,
      indent: 0,
      endIndent: 0,
    ),
    dividerColor: AppColors.dividerColor,
    fontFamily: AppConstants.fontFamily,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      outline: AppColors.border,
      brightness: Brightness.light,
      surface: AppColors.white,
      onSurface: AppColors.text,
      // outlineVariant: Colors.grey, // For more subtle borders
    ),
    chipTheme: ChipThemeData(selectedColor: Color(0xffdbefea)),
    textTheme: TextTheme(
      headlineLarge: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
      headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
      headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
      bodyMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
      bodySmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
    ),
  );

  static ThemeData get dartThemeData => ThemeData(
    // primarySwatch: AppColors.primarySwatch,
    brightness: Brightness.dark,
    useMaterial3: true,
    fontFamily: AppConstants.fontFamily,
    textTheme: TextTheme(
      titleLarge: TextStyle(
        fontFamily: AppConstants.fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      labelSmall: TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 13,
        color: AppColors.text,
      ),
      headlineMedium: TextStyle(fontSize: 36, fontWeight: FontWeight.w600),
    ),
  );
}
