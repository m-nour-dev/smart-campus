import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.primary,
    
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.background,
      titleTextStyle: TextStyle(color: Colors.white, fontSize: 20),
    ),
    textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
    colorScheme: ColorScheme.dark(
      primary: AppColors.primary,
      secondary: AppColors.hint,
      secondaryContainer: AppColors.hintContainer,
      tertiary: AppColors.success,
      tertiaryContainer: AppColors.successContainer,
      error: AppColors.error,
      errorContainer: AppColors.errorContainer
      
    ),
  );
}
