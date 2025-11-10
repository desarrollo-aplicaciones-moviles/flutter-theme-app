import 'package:flutter/material.dart';
import 'theme.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: Brightness.light),
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    textTheme: AppTypography.textTheme,
    extensions: const <ThemeExtension<dynamic>>[
      BrandColors(brand: AppColors.primary, subtle: AppColors.secondary),
      CustomTheme(accentTextColor: Colors.black87, fieldFillColor: Colors.white, borderRadius: 10.0),
    ],
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.darkPrimary, brightness: Brightness.dark),
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.darkBackground,
    textTheme: AppTypography.textTheme,
    extensions: const <ThemeExtension<dynamic>>[
      BrandColors(brand: AppColors.darkPrimary, subtle: AppColors.secondary),
      CustomTheme(accentTextColor: Colors.white70, fieldFillColor: Color(0xFF101420), borderRadius: 10.0),
    ],
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.darkPrimary,
        foregroundColor: Colors.black,
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
  );
}
