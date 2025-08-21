import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/app_export.dart';
import 'navigation_badge.dart';

/// CustomAppBar - Top navigation bar for AdventCircle
/// 
/// A customizable app bar that displays the AdventCircle logo/text,
/// cart icon with badge counter, and notification icon with badge counter.
/// Follows Material 3 design principles with proper theming support.
/// 
/// Example usage:
/// ```dart
/// Scaffold(
///   appBar: CustomAppBar(
///     title: 'AdventCircle',
///     cartCount: 3,
///     notificationCount: 5,
///     onCartTap: () => Get.toNamed(AppRoutes.cart),
///     onNotificationTap: () => Get.toNamed(AppRoutes.notifications),
///   ),
/// )
/// ```
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Title text or widget to display
  final dynamic title;

  /// Whether to show the back button
  final bool showBackButton;

  /// Custom leading widget
  final Widget? leading;

  /// List of action widgets
  final List<Widget>? actions;

  /// Number of items in cart (for badge)
  final int cartCount;

  /// Number of unread notifications (for badge)
  final int notificationCount;

  /// Callback when cart icon is tapped
  final VoidCallback? onCartTap;

  /// Callback when notification icon is tapped
  final VoidCallback? onNotificationTap;

  /// Custom background color
  final Color? backgroundColor;

  /// Whether to center the title
  final bool centerTitle;

  /// App bar elevation
  final double? elevation;

  /// Whether to show cart icon
  final bool showCart;

  /// Whether to show notification icon
  final bool showNotifications;

  /// Custom height for the app bar
  final double toolbarHeight;

  const CustomAppBar({
    Key? key,
    this.title,
    this.showBackButton = true,
    this.leading,
    this.actions,
    this.cartCount = 0,
    this.notificationCount = 0,
    this.onCartTap,
    this.onNotificationTap,
    this.backgroundColor,
    this.centerTitle = false,
    this.elevation,
    this.showCart = true,
    this.showNotifications = true,
    this.toolbarHeight = kToolbarHeight,
  }) : super(key: key);

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? AppColors.primary;
    
    // Build title widget
    Widget? titleWidget;
    if (title != null) {
      if (title is String) {
        titleWidget = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // AdventCircle logo (optional)
            Container(
              width: 28,
              height: 28,
              margin: EdgeInsets.only(right: AppSpacings.xs),
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.9),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  'A',
                  style: TextStyle(
                    color: effectiveBackgroundColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Title text
            Flexible(
              child: Text(
                title,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
      } else if (title is Widget) {
        titleWidget = title;
      }
    }

    // Build action widgets
    final List<Widget> actionWidgets = [];
    
    // Add cart icon if enabled
    if (showCart) {
      actionWidgets.add(
        _buildActionButton(
          icon: Icons.shopping_cart_outlined,
          onTap: onCartTap ?? () => Get.toNamed('/cart'),
          badgeCount: cartCount,
          semanticLabel: 'Shopping cart',
        ),
      );
    }
    
    // Add notification icon if enabled
    if (showNotifications) {
      actionWidgets.add(
        _buildActionButton(
          icon: Icons.notifications_outlined,
          onTap: onNotificationTap ?? () => Get.toNamed('/notifications'),
          badgeCount: notificationCount,
          semanticLabel: 'Notifications',
        ),
      );
    }
    
    // Add custom actions if provided
    if (actions != null) {
      actionWidgets.addAll(actions!);
    }

    return AppBar(
      backgroundColor: effectiveBackgroundColor,
      elevation: elevation ?? 2,
      centerTitle: centerTitle,
      toolbarHeight: toolbarHeight,
      title: titleWidget,
      leading: leading ?? (showBackButton && Navigator.of(context).canPop()
          ? IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: AppColors.white,
              ),
              onPressed: () => Get.back(),
              tooltip: 'Back',
            )
          : null),
      automaticallyImplyLeading: showBackButton,
      actions: actionWidgets.isNotEmpty ? actionWidgets : null,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
      ),
    );
  }

  /// Build an action button with optional badge
  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onTap,
    int? badgeCount,
    String? semanticLabel,
  }) {
    return Padding(
      padding: EdgeInsets.only(right: AppSpacings.xs),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            icon: Icon(
              icon,
              color: AppColors.white,
              size: 24,
            ),
            onPressed: onTap,
            tooltip: semanticLabel,
            splashRadius: 24,
            constraints: const BoxConstraints(
              minWidth: 48,
              minHeight: 48,
            ),
          ),
          if (badgeCount != null && badgeCount > 0)
            Positioned(
              top: 8,
              right: 8,
              child: NavigationBadge(
                count: badgeCount,
                size: 18,
              ),
            ),
        ],
      ),
    );
  }
}

/// Custom sliver app bar variant for scrollable screens
class CustomSliverAppBar extends StatelessWidget {
  /// Title text or widget to display
  final dynamic title;

  /// Whether the app bar should remain visible at the top
  final bool pinned;

  /// Whether the app bar should become visible as soon as user scrolls up
  final bool floating;

  /// Whether the app bar should snap into view
  final bool snap;

  /// Expanded height for the app bar
  final double expandedHeight;

  /// Flexible space widget
  final Widget? flexibleSpace;

  /// Number of items in cart (for badge)
  final int cartCount;

  /// Number of unread notifications (for badge)
  final int notificationCount;

  /// Callback when cart icon is tapped
  final VoidCallback? onCartTap;

  /// Callback when notification icon is tapped
  final VoidCallback? onNotificationTap;

  /// Whether to show cart icon
  final bool showCart;

  /// Whether to show notification icon
  final bool showNotifications;

  const CustomSliverAppBar({
    Key? key,
    this.title,
    this.pinned = true,
    this.floating = false,
    this.snap = false,
    this.expandedHeight = 200.0,
    this.flexibleSpace,
    this.cartCount = 0,
    this.notificationCount = 0,
    this.onCartTap,
    this.onNotificationTap,
    this.showCart = true,
    this.showNotifications = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Build action widgets
    final List<Widget> actionWidgets = [];
    
    // Add cart icon if enabled
    if (showCart) {
      actionWidgets.add(
        _buildActionButton(
          icon: Icons.shopping_cart_outlined,
          onTap: onCartTap ?? () => Get.toNamed('/cart'),
          badgeCount: cartCount,
          semanticLabel: 'Shopping cart',
        ),
      );
    }
    
    // Add notification icon if enabled
    if (showNotifications) {
      actionWidgets.add(
        _buildActionButton(
          icon: Icons.notifications_outlined,
          onTap: onNotificationTap ?? () => Get.toNamed('/notifications'),
          badgeCount: notificationCount,
          semanticLabel: 'Notifications',
        ),
      );
    }

    return SliverAppBar(
      pinned: pinned,
      floating: floating,
      snap: snap,
      expandedHeight: expandedHeight,
      backgroundColor: AppColors.primary,
      title: title is String
          ? Text(
              title,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            )
          : title as Widget?,
      flexibleSpace: flexibleSpace ??
          FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
            ),
          ),
      actions: actionWidgets.isNotEmpty ? actionWidgets : null,
    );
  }

  /// Build an action button with optional badge
  Widget _buildActionButton({
    required IconData icon,
    required VoidCallback onTap,
    int? badgeCount,
    String? semanticLabel,
  }) {
    return Padding(
      padding: EdgeInsets.only(right: AppSpacings.xs),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            icon: Icon(
              icon,
              color: AppColors.white,
              size: 24,
            ),
            onPressed: onTap,
            tooltip: semanticLabel,
            splashRadius: 24,
            constraints: const BoxConstraints(
              minWidth: 48,
              minHeight: 48,
            ),
          ),
          if (badgeCount != null && badgeCount > 0)
            Positioned(
              top: 8,
              right: 8,
              child: NavigationBadge(
                count: badgeCount,
                size: 18,
              ),
            ),
        ],
      ),
    );
  }
}