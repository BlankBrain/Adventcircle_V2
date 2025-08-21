import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/app_text_sizes.dart';

class TextThemeConfig {
  TextThemeConfig._();
  
  static TextTheme get lightTextTheme {
    return TextTheme(
      displayLarge: AppTextSizes.displayLarge.copyWith(
        color: AppColors.textPrimary,
      ),
      displayMedium: AppTextSizes.displayMedium.copyWith(
        color: AppColors.textPrimary,
      ),
      displaySmall: AppTextSizes.displaySmall.copyWith(
        color: AppColors.textPrimary,
      ),
      headlineLarge: AppTextSizes.headlineLarge.copyWith(
        color: AppColors.textPrimary,
      ),
      headlineMedium: AppTextSizes.headlineMedium.copyWith(
        color: AppColors.textPrimary,
      ),
      headlineSmall: AppTextSizes.headlineSmall.copyWith(
        color: AppColors.textPrimary,
      ),
      titleLarge: AppTextSizes.titleLarge.copyWith(
        color: AppColors.textPrimary,
      ),
      titleMedium: AppTextSizes.titleMedium.copyWith(
        color: AppColors.textPrimary,
      ),
      titleSmall: AppTextSizes.titleSmall.copyWith(
        color: AppColors.textSecondary,
      ),
      bodyLarge: AppTextSizes.bodyLarge.copyWith(
        color: AppColors.textPrimary,
      ),
      bodyMedium: AppTextSizes.bodyMedium.copyWith(
        color: AppColors.textSecondary,
      ),
      bodySmall: AppTextSizes.bodySmall.copyWith(
        color: AppColors.textSecondary,
      ),
      labelLarge: AppTextSizes.labelLarge.copyWith(
        color: AppColors.textPrimary,
      ),
      labelMedium: AppTextSizes.labelMedium.copyWith(
        color: AppColors.textSecondary,
      ),
      labelSmall: AppTextSizes.labelSmall.copyWith(
        color: AppColors.textHint,
      ),
    );
  }
  
  static TextTheme get darkTextTheme {
    return TextTheme(
      displayLarge: AppTextSizes.displayLarge.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      displayMedium: AppTextSizes.displayMedium.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      displaySmall: AppTextSizes.displaySmall.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      headlineLarge: AppTextSizes.headlineLarge.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      headlineMedium: AppTextSizes.headlineMedium.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      headlineSmall: AppTextSizes.headlineSmall.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      titleLarge: AppTextSizes.titleLarge.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      titleMedium: AppTextSizes.titleMedium.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      titleSmall: AppTextSizes.titleSmall.copyWith(
        color: AppColors.textSecondaryDark,
      ),
      bodyLarge: AppTextSizes.bodyLarge.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      bodyMedium: AppTextSizes.bodyMedium.copyWith(
        color: AppColors.textSecondaryDark,
      ),
      bodySmall: AppTextSizes.bodySmall.copyWith(
        color: AppColors.textSecondaryDark,
      ),
      labelLarge: AppTextSizes.labelLarge.copyWith(
        color: AppColors.textPrimaryDark,
      ),
      labelMedium: AppTextSizes.labelMedium.copyWith(
        color: AppColors.textSecondaryDark,
      ),
      labelSmall: AppTextSizes.labelSmall.copyWith(
        color: AppColors.textSecondaryDark.withOpacity(0.7),
      ),
    );
  }
}