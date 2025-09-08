import 'package:airtag/consts/responsive_constants.dart';
import 'package:airtag/consts/textStyles_constants.dart';
import 'package:flutter/material.dart';

class AppTheme {
  
  static const Color primaryColor = Color(0xFF3B6BB4);

  // Theme for small phones (e.g., ~320-375px width)
  static ThemeData smallPhoneTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      brightness: Brightness.light,
    ),
    textTheme: TextTheme(
      bodySmall: AppTextStyles.smallPhoneSmall,
      bodyMedium: AppTextStyles.smallPhoneRegular,
      bodyLarge: AppTextStyles.smallPhoneLarge,
      headlineMedium: AppTextStyles.smallPhoneHeading,
    ),
    iconTheme: IconThemeData(
      size: ResponsiveSizes.smallPhone['iconSize']['regular'], // 20.0
      color: primaryColor,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      titleTextStyle: AppTextStyles.smallPhoneHeading.copyWith(color: Colors.white),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: primaryColor,
      textTheme: ButtonTextTheme.primary,
    ),
  );

  // Theme for big phones (e.g., ~414-480px width)
  static ThemeData bigPhoneTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      primary: primaryColor,
      brightness: Brightness.light,
    ),
    textTheme: TextTheme(
      bodySmall: AppTextStyles.bigPhoneSmall,
      bodyMedium: AppTextStyles.bigPhoneRegular,
      bodyLarge: AppTextStyles.bigPhoneLarge,
      headlineMedium: AppTextStyles.bigPhoneHeading,
    ),
    iconTheme: IconThemeData(
      size: ResponsiveSizes.bigPhone['iconSize']['regular'], // 24.0
      color: primaryColor,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      titleTextStyle: AppTextStyles.bigPhoneHeading.copyWith(color: Colors.white),
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: primaryColor,
      textTheme: ButtonTextTheme.primary,
    ),
  );
}