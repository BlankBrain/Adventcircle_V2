import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/app_export.dart';
import 'tab_icon.dart';

/// CustomBottomNavBar - Bottom navigation with 5 tabs for AdventCircle
/// 
/// A responsive bottom navigation bar that provides access to the main
/// sections of the app. Features animated tab transitions, badge support,
/// and follows Material 3 design principles.
/// 
/// Example usage:
/// ```dart
/// Scaffold(
///   bottomNavigationBar: CustomBottomNavBar(
///     currentIndex: controller.currentIndex.value,
///     onTap: controller.changeTab,
///     cartCount: controller.cartCount.value,
///     notificationCount: controller.notificationCount.value,
///   ),
/// )
/// ```
class CustomBottomNavBar extends StatelessWidget {
  /// Currently selected tab index
  final int currentIndex;

  /// Callback when a tab is tapped
  final Function(int) onTap;

  /// Number of items in cart (for badge)
  final int cartCount;

  /// Number of unread notifications (for badge on menu)
  final int notificationCount;

  /// Custom height for the navigation bar
  final double? height;

  /// Background color (defaults to surface color)
  final Color? backgroundColor;

  /// Whether to show labels under icons
  final bool showLabels;

  /// Custom active color
  final Color? activeColor;

  /// Custom inactive color
  final Color? inactiveColor;

  const CustomBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
    this.cartCount = 0,
    this.notificationCount = 0,
    this.height,
    this.backgroundColor,
    this.showLabels = true,
    this.activeColor,
    this.inactiveColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectiveBackgroundColor = backgroundColor ?? AppColors.surface;
    final effectiveActiveColor = activeColor ?? AppColors.primary;
    final effectiveInactiveColor = inactiveColor ?? AppColors.grey;
    final effectiveHeight = height ?? (showLabels ? 65.0 : 56.0);

    // Tab items configuration
    final tabItems = [
      _TabItem(
        iconPath: 'assets/icons/navigation/feed.png',
        label: 'feed'.tr,
        badgeCount: null,
      ),
      _TabItem(
        iconPath: 'assets/icons/navigation/message.png',
        label: 'messages'.tr,
        badgeCount: null,
      ),
      _TabItem(
        iconPath: 'assets/icons/navigation/church.png',
        label: 'church'.tr,
        badgeCount: null,
      ),
      _TabItem(
        iconPath: 'assets/icons/navigation/cart.png',
        label: 'marketplace'.tr,
        badgeCount: cartCount > 0 ? cartCount : null,
      ),
      _TabItem(
        iconPath: 'assets/icons/navigation/more.png',
        label: 'menu'.tr,
        badgeCount: notificationCount > 0 ? notificationCount : null,
      ),
    ];

    return Container(
      height: effectiveHeight,
      decoration: BoxDecoration(
        color: effectiveBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(
            tabItems.length,
            (index) => Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => onTap(index),
                  splashColor: effectiveActiveColor.withOpacity(0.1),
                  highlightColor: effectiveActiveColor.withOpacity(0.05),
                  child: Semantics(
                    selected: currentIndex == index,
                    label: '${tabItems[index].label} tab',
                    hint: currentIndex == index 
                        ? 'Currently selected' 
                        : 'Tap to navigate to ${tabItems[index].label}',
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: AppSpacings.xs,
                      ),
                      child: TabIcon(
                        iconPath: tabItems[index].iconPath,
                        label: tabItems[index].label,
                        isActive: currentIndex == index,
                        badgeCount: tabItems[index].badgeCount,
                        activeColor: effectiveActiveColor,
                        inactiveColor: effectiveInactiveColor,
                        showLabel: showLabels,
                        iconSize: 24,
                        labelSize: 10,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Internal class to represent tab item data
class _TabItem {
  final String iconPath;
  final String label;
  final int? badgeCount;

  const _TabItem({
    required this.iconPath,
    required this.label,
    this.badgeCount,
  });
}