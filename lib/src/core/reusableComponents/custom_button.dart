import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/app_spacings.dart';
import '../constants/app_text_sizes.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final bool isDisabled;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;
  final Widget? icon;
  final MainAxisAlignment mainAxisAlignment;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.isDisabled = false,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.icon,
    this.mainAxisAlignment = MainAxisAlignment.center,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isEnabled = !isDisabled && !isLoading && onPressed != null;
    
    final Color bgColor = backgroundColor ?? 
        (isOutlined ? Colors.transparent : AppColors.primary);
    
    final Color fgColor = textColor ?? 
        (isOutlined 
            ? AppColors.primary 
            : (isDark ? AppColors.black : AppColors.white));

    return SizedBox(
      width: width,
      height: height ?? 48,
      child: isOutlined
          ? OutlinedButton(
              onPressed: isEnabled ? onPressed : null,
              style: OutlinedButton.styleFrom(
                padding: padding ?? AppSpacings.buttonPadding,
                shape: RoundedRectangleBorder(
                  borderRadius: borderRadius ?? AppSpacings.borderRadiusMd,
                ),
                side: BorderSide(
                  color: isEnabled ? AppColors.primary : AppColors.greyLight,
                  width: 1.5,
                ),
              ),
              child: _buildButtonContent(fgColor),
            )
          : ElevatedButton(
              onPressed: isEnabled ? onPressed : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: bgColor,
                padding: padding ?? AppSpacings.buttonPadding,
                shape: RoundedRectangleBorder(
                  borderRadius: borderRadius ?? AppSpacings.borderRadiusMd,
                ),
                elevation: isEnabled ? 2 : 0,
              ),
              child: _buildButtonContent(fgColor),
            ),
    );
  }

  Widget _buildButtonContent(Color textColor) {
    if (isLoading) {
      return SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(textColor),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: mainAxisAlignment,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon!,
          const SizedBox(width: AppSpacings.xs),
          Flexible(
            child: Text(
              text,
              style: AppTextSizes.button.copyWith(
                color: isDisabled ? AppColors.textDisabled : textColor,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }

    return Text(
      text,
      style: AppTextSizes.button.copyWith(
        color: isDisabled ? AppColors.textDisabled : textColor,
      ),
      overflow: TextOverflow.ellipsis,
    );
  }
}