import '../../../../core/app_export.dart';
import 'navigation_badge.dart';

/// TabIcon - Animated tab icon widget with active/inactive states
/// 
/// A reusable tab icon component that provides visual feedback for navigation
/// state changes. Supports icon images, labels, badges, and smooth color transitions.
/// 
/// Example usage:
/// ```dart
/// TabIcon(
///   iconPath: 'assets/icons/navigation/feed.png',
///   label: 'Feed',
///   isActive: true,
///   badgeCount: 5,
///   onTap: () => controller.changeTab(0),
/// )
/// ```
class TabIcon extends StatelessWidget {
  /// Path to the icon image asset
  final String iconPath;

  /// Label text displayed under the icon
  final String label;

  /// Whether this tab is currently active
  final bool isActive;

  /// Optional badge count (0 or null to hide)
  final int? badgeCount;

  /// Callback when tab is tapped
  final VoidCallback? onTap;

  /// Custom active color (defaults to primary)
  final Color? activeColor;

  /// Custom inactive color (defaults to grey)
  final Color? inactiveColor;

  /// Icon size (defaults to 24)
  final double iconSize;

  /// Label text size (defaults to 10)
  final double labelSize;

  /// Whether to show the label
  final bool showLabel;

  /// Animation duration for color transitions
  final Duration animationDuration;

  const TabIcon({
    Key? key,
    required this.iconPath,
    required this.label,
    this.isActive = false,
    this.badgeCount,
    this.onTap,
    this.activeColor,
    this.inactiveColor,
    this.iconSize = 24,
    this.labelSize = 10,
    this.showLabel = true,
    this.animationDuration = const Duration(milliseconds: 200),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final effectiveActiveColor = activeColor ?? AppColors.primary;
    final effectiveInactiveColor = inactiveColor ?? AppColors.grey;
    
    return InkWell(
      onTap: onTap,
      borderRadius: AppSpacings.borderRadiusSm,
      child: AnimatedContainer(
        duration: animationDuration,
        constraints: const BoxConstraints(
          minHeight: 40.0,
          maxHeight: 65.0,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacings.xxs,
          vertical: 2.0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon with badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Icon
                AnimatedContainer(
                  duration: animationDuration,
                  width: iconSize,
                  height: iconSize,
                  child: ColorFiltered(
                    colorFilter: ColorFilter.mode(
                      isActive ? effectiveActiveColor : effectiveInactiveColor,
                      BlendMode.srcIn,
                    ),
                    child: Image.asset(
                      iconPath,
                      width: iconSize,
                      height: iconSize,
                      fit: BoxFit.contain,
                      // Accessibility
                      semanticLabel: label,
                      errorBuilder: (context, error, stackTrace) {
                        // Fallback icon if asset fails to load
                        return Icon(
                          Icons.error_outline,
                          size: iconSize,
                          color: effectiveInactiveColor,
                        );
                      },
                    ),
                  ),
                ),
                // Badge (if applicable)
                if (badgeCount != null && badgeCount! > 0)
                  NavigationBadge(
                    count: badgeCount!,
                    size: 16,
                    offset: const Offset(8, -4),
                  ),
              ],
            ),
            // Label
            if (showLabel) ...[
              SizedBox(height: 2.0),
              AnimatedDefaultTextStyle(
                duration: animationDuration,
                style: TextStyle(
                  color: isActive ? effectiveActiveColor : effectiveInactiveColor,
                  fontSize: labelSize,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  height: 1.0,
                  letterSpacing: -0.2,
                ),
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  // Accessibility
                  semanticsLabel: isActive ? '$label, selected' : label,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}