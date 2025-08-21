import 'package:flutter/material.dart';
import '../../../../core/app_export.dart';

/// NavigationBadge - Reusable badge counter widget for cart/notifications
/// 
/// A small circular badge that displays a count value, typically used to show
/// the number of unread notifications or items in a cart. The badge automatically
/// hides when the count is 0.
/// 
/// Example usage:
/// ```dart
/// Stack(
///   children: [
///     Icon(Icons.shopping_cart),
///     NavigationBadge(count: 3),
///   ],
/// )
/// ```
class NavigationBadge extends StatelessWidget {
  /// The number to display in the badge
  final int count;

  /// Background color of the badge (defaults to error color)
  final Color? backgroundColor;

  /// Text color for the count (defaults to white)
  final Color? textColor;

  /// Position of the badge relative to its parent
  final AlignmentGeometry alignment;

  /// Custom offset for fine-tuning badge position
  final Offset offset;

  /// Maximum count to display (shows 'max+' for higher values)
  final int maxCount;

  /// Size of the badge (defaults to 18)
  final double size;

  /// Whether to show the badge even when count is 0
  final bool showZero;

  const NavigationBadge({
    Key? key,
    required this.count,
    this.backgroundColor,
    this.textColor,
    this.alignment = Alignment.topRight,
    this.offset = const Offset(-2, 2),
    this.maxCount = 99,
    this.size = 18,
    this.showZero = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Hide badge if count is 0 and showZero is false
    if (count <= 0 && !showZero) {
      return const SizedBox.shrink();
    }

    // Determine display text
    final displayText = count > maxCount ? '$maxCount+' : count.toString();

    return Positioned(
      top: alignment == Alignment.topRight || alignment == Alignment.topLeft
          ? offset.dy
          : null,
      bottom: alignment == Alignment.bottomRight ||
              alignment == Alignment.bottomLeft
          ? offset.dy
          : null,
      right: alignment == Alignment.topRight || alignment == Alignment.bottomRight
          ? offset.dx
          : null,
      left: alignment == Alignment.topLeft || alignment == Alignment.bottomLeft
          ? offset.dx
          : null,
      child: IgnorePointer(
        child: Container(
          constraints: BoxConstraints(
            minWidth: size,
            minHeight: size,
          ),
          padding: EdgeInsets.all(AppSpacings.xxs),
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.error,
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.white,
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowDark,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Text(
              displayText,
              style: TextStyle(
                color: textColor ?? AppColors.white,
                fontSize: size * 0.55,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
              textAlign: TextAlign.center,
              // Accessibility
              semanticsLabel: 'Badge count: $count',
            ),
          ),
        ),
      ),
    );
  }
}