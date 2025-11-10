import 'package:flutter/material.dart';

class AppColors {
  // Light
  static const Color primary = Color(0xFF0066CC);
  static const Color secondary = Color(0xFF00AA88);
  static const Color background = Color(0xFFF5F7FA);
  static const Color surface = Colors.white;

  // Dark
  static const Color darkPrimary = Color(0xFF4EA1FF);
  static const Color darkBackground = Color(0xFF0B1020);
}

class AppTypography {
  static const String fontFamily = 'Roboto';

  static TextTheme textTheme = const TextTheme(
    titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    bodyLarge: TextStyle(fontSize: 16),
    bodyMedium: TextStyle(fontSize: 14),
    labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
  );
}

@immutable
class BrandColors extends ThemeExtension<BrandColors> {
  final Color? brand;
  final Color? subtle;

  const BrandColors({this.brand, this.subtle});

  @override
  BrandColors copyWith({Color? brand, Color? subtle}) {
    return BrandColors(brand: brand ?? this.brand, subtle: subtle ?? this.subtle);
  }

  @override
  BrandColors lerp(ThemeExtension<BrandColors>? other, double t) {
    if (other is! BrandColors) return this;
    return BrandColors(
      brand: Color.lerp(brand, other.brand, t),
      subtle: Color.lerp(subtle, other.subtle, t),
    );
  }

  static BrandColors of(BuildContext context) {
    final ext = Theme.of(context).extension<BrandColors>();
    return ext ?? const BrandColors(brand: AppColors.primary, subtle: AppColors.secondary);
  }
}

@immutable
class CustomTheme extends ThemeExtension<CustomTheme> {
  final Color? accentTextColor;
  final Color? fieldFillColor;
  final double? borderRadius;

  const CustomTheme({this.accentTextColor, this.fieldFillColor, this.borderRadius});

  @override
  CustomTheme copyWith({Color? accentTextColor, Color? fieldFillColor, double? borderRadius}) {
    return CustomTheme(
      accentTextColor: accentTextColor ?? this.accentTextColor,
      fieldFillColor: fieldFillColor ?? this.fieldFillColor,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  CustomTheme lerp(ThemeExtension<CustomTheme>? other, double t) {
    if (other is! CustomTheme) return this;
    return CustomTheme(
      accentTextColor: Color.lerp(accentTextColor, other.accentTextColor, t),
      fieldFillColor: Color.lerp(fieldFillColor, other.fieldFillColor, t),
      borderRadius: (borderRadius == null || other.borderRadius == null)
          ? borderRadius ?? other.borderRadius
          : lerpDouble(borderRadius!, other.borderRadius!, t),
    );
  }

  static CustomTheme of(BuildContext context) {
    final ext = Theme.of(context).extension<CustomTheme>();
    return ext ?? const CustomTheme(accentTextColor: Colors.black, fieldFillColor: Colors.transparent, borderRadius: 8.0);
  }
}

double? lerpDouble(double a, double b, double t) => a + (b - a) * t;
