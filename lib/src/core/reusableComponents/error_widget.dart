import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_spacings.dart';
import '../constants/app_text_sizes.dart';
import '../constants/app_icons.dart';
import 'custom_button.dart';

class CustomErrorWidget extends StatelessWidget {
  final String? title;
  final String message;
  final VoidCallback? onRetry;
  final IconData? icon;
  final Widget? image;
  final String? retryText;

  const CustomErrorWidget({
    super.key,
    this.title,
    required this.message,
    this.onRetry,
    this.icon,
    this.image,
    this.retryText,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Center(
      child: Padding(
        padding: AppSpacings.paddingLg,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null) 
              image!
            else
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon ?? AppIcons.errorIcon,
                  size: 40,
                  color: AppColors.error,
                ),
              ),
            const SizedBox(height: AppSpacings.lg),
            if (title != null) ...[
              Text(
                title!,
                style: AppTextSizes.headlineMedium.copyWith(
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacings.sm),
            ],
            Text(
              message,
              style: AppTextSizes.bodyMedium.copyWith(
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppSpacings.xl),
              CustomButton(
                text: retryText ?? 'Retry',
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded, size: 20),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String? title;
  final String message;
  final VoidCallback? onAction;
  final IconData? icon;
  final Widget? image;
  final String? actionText;

  const EmptyStateWidget({
    super.key,
    this.title,
    required this.message,
    this.onAction,
    this.icon,
    this.image,
    this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Center(
      child: Padding(
        padding: AppSpacings.paddingLg,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (image != null) 
              image!
            else
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.greyLight.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon ?? Icons.inbox_rounded,
                  size: 50,
                  color: AppColors.grey,
                ),
              ),
            const SizedBox(height: AppSpacings.lg),
            if (title != null) ...[
              Text(
                title!,
                style: AppTextSizes.headlineMedium.copyWith(
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacings.sm),
            ],
            Text(
              message,
              style: AppTextSizes.bodyMedium.copyWith(
                color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            if (onAction != null) ...[
              const SizedBox(height: AppSpacings.xl),
              CustomButton(
                text: actionText ?? 'Get Started',
                onPressed: onAction,
                icon: const Icon(Icons.add_rounded, size: 20),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class NetworkErrorWidget extends StatelessWidget {
  final VoidCallback? onRetry;

  const NetworkErrorWidget({
    super.key,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return CustomErrorWidget(
      title: 'No Internet Connection',
      message: 'Please check your internet connection and try again.',
      icon: Icons.wifi_off_rounded,
      onRetry: onRetry,
      retryText: 'Try Again',
    );
  }
}