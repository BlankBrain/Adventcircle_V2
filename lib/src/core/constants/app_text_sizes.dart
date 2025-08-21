import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextSizes {
  AppTextSizes._();
  
  // Font sizes
  static const double sizeXxs = 10.0;
  static const double sizeXs = 12.0;
  static const double sizeSm = 14.0;
  static const double sizeMd = 16.0;
  static const double sizeLg = 18.0;
  static const double sizeXl = 20.0;
  static const double sizeXxl = 24.0;
  static const double sizeXxxl = 32.0;
  static const double sizeDisplay = 40.0;
  
  // Font weights
  static const FontWeight weightLight = FontWeight.w300;
  static const FontWeight weightRegular = FontWeight.w400;
  static const FontWeight weightMedium = FontWeight.w500;
  static const FontWeight weightSemiBold = FontWeight.w600;
  static const FontWeight weightBold = FontWeight.w700;
  static const FontWeight weightExtraBold = FontWeight.w800;
  
  // Line heights
  static const double lineHeightTight = 1.2;
  static const double lineHeightNormal = 1.5;
  static const double lineHeightRelaxed = 1.75;
  static const double lineHeightLoose = 2.0;
  
  // Letter spacing
  static const double letterSpacingTight = -0.5;
  static const double letterSpacingNormal = 0.0;
  static const double letterSpacingWide = 0.5;
  static const double letterSpacingWider = 1.0;
  static const double letterSpacingWidest = 1.5;
  
  // Convenience getters for common text styles
  static TextStyle get medium => bodyMedium;
  static TextStyle get large => bodyLarge;
  static TextStyle get small => bodySmall;

  // Text styles
  static const TextStyle displayLarge = TextStyle(
    fontSize: sizeDisplay,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: letterSpacingTight,
  );
  
  static const TextStyle displayMedium = TextStyle(
    fontSize: sizeXxxl,
    fontWeight: weightBold,
    height: lineHeightTight,
    letterSpacing: letterSpacingTight,
  );
  
  static const TextStyle displaySmall = TextStyle(
    fontSize: sizeXxl,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
  );
  
  static const TextStyle headlineLarge = TextStyle(
    fontSize: sizeXl,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
  );
  
  static const TextStyle headlineMedium = TextStyle(
    fontSize: sizeLg,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
  );
  
  static const TextStyle headlineSmall = TextStyle(
    fontSize: sizeMd,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
  );
  
  static const TextStyle titleLarge = TextStyle(
    fontSize: sizeLg,
    fontWeight: weightMedium,
    height: lineHeightNormal,
  );
  
  static const TextStyle titleMedium = TextStyle(
    fontSize: sizeMd,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: letterSpacingWide,
  );
  
  static const TextStyle titleSmall = TextStyle(
    fontSize: sizeSm,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: letterSpacingWide,
  );
  
  static const TextStyle bodyLarge = TextStyle(
    fontSize: sizeMd,
    fontWeight: weightRegular,
    height: lineHeightRelaxed,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontSize: sizeSm,
    fontWeight: weightRegular,
    height: lineHeightRelaxed,
  );
  
  static const TextStyle bodySmall = TextStyle(
    fontSize: sizeXs,
    fontWeight: weightRegular,
    height: lineHeightRelaxed,
  );
  
  static const TextStyle labelLarge = TextStyle(
    fontSize: sizeSm,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: letterSpacingWide,
  );
  
  static const TextStyle labelMedium = TextStyle(
    fontSize: sizeXs,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: letterSpacingWider,
  );
  
  static const TextStyle labelSmall = TextStyle(
    fontSize: sizeXxs,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: letterSpacingWidest,
  );
  
  // Button text style
  static const TextStyle button = TextStyle(
    fontSize: sizeSm,
    fontWeight: weightSemiBold,
    height: lineHeightNormal,
    letterSpacing: letterSpacingWider,
  );
  
  // Caption text style
  static const TextStyle caption = TextStyle(
    fontSize: sizeXs,
    fontWeight: weightRegular,
    height: lineHeightNormal,
    color: AppColors.textSecondary,
  );
  
  // Overline text style
  static const TextStyle overline = TextStyle(
    fontSize: sizeXxs,
    fontWeight: weightMedium,
    height: lineHeightNormal,
    letterSpacing: letterSpacingWidest,
  );
}