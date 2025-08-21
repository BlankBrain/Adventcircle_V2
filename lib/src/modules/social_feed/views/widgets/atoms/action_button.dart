import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/app_export.dart';

/// ActionButton - A customizable button for social feed interactions
/// 
/// Features:
/// - Icon with optional text label
/// - Pressed/unpressed states with animation
/// - Count display for likes, comments, shares
/// - Loading state with shimmer
/// - Customizable colors and sizes
/// - Accessibility support
/// 
/// Example usage:
/// ```dart
/// ActionButton(
///   icon: Icons.favorite_outline,
///   activeIcon: Icons.favorite,
///   label: 'Like',
///   count: 42,
///   isActive: isLiked,
///   onPressed: () => toggleLike(),
/// )
/// ```
class ActionButton extends StatefulWidget {
  /// Default icon when button is not active
  final IconData icon;
  
  /// Icon to show when button is active (optional)
  final IconData? activeIcon;
  
  /// Optional text label
  final String? label;
  
  /// Count to display (e.g., number of likes)
  final int? count;
  
  /// Whether the button is in active/pressed state
  final bool isActive;
  
  /// Whether the button is in loading state
  final bool isLoading;
  
  /// Callback when button is pressed
  final VoidCallback? onPressed;
  
  /// Icon color when inactive
  final Color? iconColor;
  
  /// Icon color when active
  final Color? activeIconColor;
  
  /// Text color
  final Color? textColor;
  
  /// Icon size
  final double iconSize;
  
  /// Whether to show count even when it's 0
  final bool showZeroCount;
  
  /// Whether to animate state changes
  final bool animate;
  
  /// Custom semantics label
  final String? semanticsLabel;

  const ActionButton({
    super.key,
    required this.icon,
    this.activeIcon,
    this.label,
    this.count,
    this.isActive = false,
    this.isLoading = false,
    this.onPressed,
    this.iconColor,
    this.activeIconColor,
    this.textColor,
    this.iconSize = 20.0,
    this.showZeroCount = false,
    this.animate = true,
    this.semanticsLabel,
  });

  @override
  State<ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<ActionButton> 
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.85,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(ActionButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive && widget.animate) {
      _animationController.forward().then((_) {
        _animationController.reverse();
      });
    }
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}K';
    }
    return count.toString();
  }

  String _getSemanticLabel() {
    if (widget.semanticsLabel != null) {
      return widget.semanticsLabel!;
    }
    
    String label = widget.label ?? 'Action button';
    if (widget.count != null && (widget.count! > 0 || widget.showZeroCount)) {
      label += ', ${widget.count} ${widget.label?.toLowerCase() ?? 'interactions'}';
    }
    if (widget.isActive) {
      label += ', active';
    }
    return label;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultIconColor = widget.iconColor ?? AppColors.textSecondary;
    final defaultActiveColor = widget.activeIconColor ?? AppColors.primary;
    final defaultTextColor = widget.textColor ?? AppColors.textSecondary;
    
    final currentIcon = widget.isActive && widget.activeIcon != null 
        ? widget.activeIcon! 
        : widget.icon;
    final currentIconColor = widget.isActive ? defaultActiveColor : defaultIconColor;
    final currentTextColor = widget.isActive ? defaultActiveColor : defaultTextColor;

    return Semantics(
      label: _getSemanticLabel(),
      button: true,
      enabled: widget.onPressed != null && !widget.isLoading,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.isLoading ? null : widget.onPressed,
          borderRadius: BorderRadius.circular(AppSpacings.radiusSm),
          splashColor: currentIconColor.withOpacity(0.1),
          highlightColor: currentIconColor.withOpacity(0.05),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacings.xs,
              vertical: AppSpacings.xxs,
            ),
            child: AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value,
                  child: child,
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Icon
                  if (widget.isLoading)
                    _buildLoadingShimmer()
                  else
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      transitionBuilder: (child, animation) {
                        return ScaleTransition(
                          scale: animation,
                          child: child,
                        );
                      },
                      child: Icon(
                        currentIcon,
                        key: ValueKey(currentIcon),
                        size: widget.iconSize,
                        color: currentIconColor,
                      ),
                    ),
                  
                  // Spacing between icon and text
                  if ((widget.label != null || 
                       (widget.count != null && (widget.count! > 0 || widget.showZeroCount))) &&
                      !widget.isLoading)
                    const SizedBox(width: AppSpacings.xxs),
                  
                  // Label and/or Count
                  if (!widget.isLoading && 
                      (widget.label != null || 
                       (widget.count != null && (widget.count! > 0 || widget.showZeroCount))))
                    Flexible(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: TextStyle(
                          fontSize: AppTextSizes.sizeXs,
                          fontWeight: FontWeight.w500,
                          color: currentTextColor,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (widget.label != null)
                              Text(
                                widget.label!,
                                overflow: TextOverflow.ellipsis,
                              ),
                            if (widget.label != null && 
                                widget.count != null && 
                                (widget.count! > 0 || widget.showZeroCount))
                              const Text(' '),
                            if (widget.count != null && 
                                (widget.count! > 0 || widget.showZeroCount))
                              Text(
                                '(${_formatCount(widget.count!)})',
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return Shimmer.fromColors(
      baseColor: AppColors.greyLight,
      highlightColor: AppColors.white,
      child: Container(
        width: widget.iconSize,
        height: widget.iconSize,
        decoration: BoxDecoration(
          color: AppColors.greyLight,
          borderRadius: BorderRadius.circular(AppSpacings.radiusXs),
        ),
      ),
    );
  }
}