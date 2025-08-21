/// Example usage of navigation widgets for AdventCircle
/// 
/// This file demonstrates how to integrate the custom navigation widgets
/// in a typical screen implementation.

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/app_export.dart';
import 'navigation_exports.dart';

/// Example main screen with navigation
class ExampleNavigationScreen extends StatelessWidget {
  const ExampleNavigationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Using GetX controller for state management
    final controller = Get.put(NavigationExampleController());

    return Obx(() => Scaffold(
      // Custom App Bar
      appBar: CustomAppBar(
        title: 'AdventCircle',
        cartCount: controller.cartCount.value,
        notificationCount: controller.notificationCount.value,
        onCartTap: () {
          Get.toNamed('/cart');
          print('Cart tapped with ${controller.cartCount.value} items');
        },
        onNotificationTap: () {
          Get.toNamed('/notifications');
          print('Notifications tapped with ${controller.notificationCount.value} unread');
        },
        showBackButton: false,
      ),
      
      // Main content
      body: IndexedStack(
        index: controller.currentIndex.value,
        children: [
          _buildFeedPage(),
          _buildMessagesPage(),
          _buildChurchPage(),
          _buildMarketplacePage(),
          _buildMenuPage(),
        ],
      ),
      
      // Custom Bottom Navigation Bar
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: controller.currentIndex.value,
        onTap: controller.changeTab,
        cartCount: controller.cartCount.value,
        notificationCount: controller.notificationCount.value,
      ),
    ));
  }

  Widget _buildFeedPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.home, size: 64, color: AppColors.primary),
          SizedBox(height: AppSpacings.md),
          Text(
            'Feed Page',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacings.xs),
          Text(
            'Church updates and community posts',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessagesPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.message, size: 64, color: AppColors.primary),
          SizedBox(height: AppSpacings.md),
          Text(
            'Messages Page',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacings.xs),
          Text(
            'Chat with church members',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChurchPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.church, size: 64, color: AppColors.primary),
          SizedBox(height: AppSpacings.md),
          Text(
            'Find a Church',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacings.xs),
          Text(
            'Discover churches near you',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMarketplacePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_cart, size: 64, color: AppColors.primary),
          SizedBox(height: AppSpacings.md),
          Text(
            'Marketplace',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacings.xs),
          Text(
            'Products and services from members',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.menu, size: 64, color: AppColors.primary),
          SizedBox(height: AppSpacings.md),
          Text(
            'Menu',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacings.xs),
          Text(
            'Settings and more options',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

/// Example controller for navigation state
class NavigationExampleController extends GetxController {
  // Observable state
  final currentIndex = 0.obs;
  final cartCount = 3.obs;
  final notificationCount = 5.obs;

  // Change current tab
  void changeTab(int index) {
    currentIndex.value = index;
    print('Changed to tab: $index');
  }

  // Add item to cart
  void addToCart() {
    cartCount.value++;
  }

  // Remove item from cart
  void removeFromCart() {
    if (cartCount.value > 0) {
      cartCount.value--;
    }
  }

  // Mark notification as read
  void markNotificationRead() {
    if (notificationCount.value > 0) {
      notificationCount.value--;
    }
  }

  // Clear all notifications
  void clearNotifications() {
    notificationCount.value = 0;
  }
}

/// Example of using CustomSliverAppBar in a scrollable screen
class ExampleScrollableScreen extends StatelessWidget {
  const ExampleScrollableScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NavigationExampleController>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Sliver App Bar
          CustomSliverAppBar(
            title: 'Church Events',
            expandedHeight: 200,
            pinned: true,
            floating: false,
            snap: false,
            cartCount: controller.cartCount.value,
            notificationCount: controller.notificationCount.value,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.event,
                        size: 48,
                        color: AppColors.white,
                      ),
                      SizedBox(height: AppSpacings.sm),
                      Text(
                        'Upcoming Events',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Content
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Card(
                margin: EdgeInsets.symmetric(
                  horizontal: AppSpacings.md,
                  vertical: AppSpacings.xs,
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary,
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(color: AppColors.white),
                    ),
                  ),
                  title: Text('Event ${index + 1}'),
                  subtitle: Text('Event description goes here'),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
              childCount: 20,
            ),
          ),
        ],
      ),
    );
  }
}

/// Example of standalone navigation widgets
class StandaloneExamples extends StatelessWidget {
  const StandaloneExamples({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Navigation Widget Examples')),
      body: Padding(
        padding: AppSpacings.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Navigation Badge Examples
            Text(
              'Navigation Badges:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: AppSpacings.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Stack(
                  children: [
                    Icon(Icons.shopping_cart, size: 32),
                    NavigationBadge(count: 3),
                  ],
                ),
                Stack(
                  children: [
                    Icon(Icons.notifications, size: 32),
                    NavigationBadge(
                      count: 99,
                      backgroundColor: AppColors.secondary,
                    ),
                  ],
                ),
                Stack(
                  children: [
                    Icon(Icons.message, size: 32),
                    NavigationBadge(
                      count: 150,
                      maxCount: 99,
                    ),
                  ],
                ),
              ],
            ),
            
            SizedBox(height: AppSpacings.xl),
            
            // Tab Icon Examples
            Text(
              'Tab Icons:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: AppSpacings.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TabIcon(
                  iconPath: 'assets/icons/navigation/feed.png',
                  label: 'Feed',
                  isActive: true,
                  onTap: () => print('Feed tapped'),
                ),
                TabIcon(
                  iconPath: 'assets/icons/navigation/message.png',
                  label: 'Messages',
                  isActive: false,
                  badgeCount: 5,
                  onTap: () => print('Messages tapped'),
                ),
                TabIcon(
                  iconPath: 'assets/icons/navigation/church.png',
                  label: 'Church',
                  isActive: false,
                  onTap: () => print('Church tapped'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}