# AdventCircle Navigation Widgets

A comprehensive set of production-ready navigation widgets for the AdventCircle faith community app, following Material 3 design principles and GetX state management patterns.

## 📦 Widget Components

### 1. CustomAppBar
A customizable top navigation bar featuring the AdventCircle branding, cart, and notification badges.

**Features:**
- AdventCircle logo/text display
- Cart icon with badge counter
- Notification icon with badge counter
- Material 3 theming support
- Accessibility compliant
- Responsive design

**Usage:**
```dart
CustomAppBar(
  title: 'AdventCircle',
  cartCount: 3,
  notificationCount: 5,
  onCartTap: () => Get.toNamed(AppRoutes.cart),
  onNotificationTap: () => Get.toNamed(AppRoutes.notifications),
)
```

### 2. CustomBottomNavBar
A bottom navigation bar with 5 main tabs for app navigation.

**Tabs:**
- Feed (Home) - Community updates
- Messages - Chat functionality
- Church - Find churches nearby
- Marketplace - Products and services
- Menu - Settings and options

**Features:**
- Active state animations
- Badge support for cart and notifications
- Smooth color transitions
- Label visibility control
- Responsive touch targets

**Usage:**
```dart
CustomBottomNavBar(
  currentIndex: controller.currentIndex.value,
  onTap: controller.changeTab,
  cartCount: controller.cartCount.value,
  notificationCount: controller.notificationCount.value,
)
```

### 3. NavigationBadge
A reusable badge counter widget for displaying notification counts.

**Features:**
- Auto-hide when count is 0
- Max count display (99+)
- Customizable colors
- Shadow effects
- Accessibility labels

**Usage:**
```dart
Stack(
  children: [
    Icon(Icons.shopping_cart),
    NavigationBadge(
      count: 5,
      backgroundColor: AppColors.error,
    ),
  ],
)
```

### 4. TabIcon
An animated tab icon widget with active/inactive states.

**Features:**
- Color transitions
- Badge overlay support
- Label display options
- Error handling for missing assets
- Semantic labels

**Usage:**
```dart
TabIcon(
  iconPath: 'assets/icons/navigation/feed.png',
  label: 'Feed',
  isActive: true,
  badgeCount: 3,
  onTap: () => controller.changeTab(0),
)
```

### 5. CustomSliverAppBar
A sliver variant of the app bar for scrollable screens.

**Features:**
- Expandable/collapsible header
- Flexible space support
- Pin/float/snap behaviors
- Gradient backgrounds
- Cart and notification badges

**Usage:**
```dart
CustomSliverAppBar(
  title: 'Church Events',
  expandedHeight: 200,
  pinned: true,
  cartCount: 3,
  notificationCount: 5,
)
```

## 🎨 Design System

### Colors
- **Primary:** #18457A (Adventist Blue)
- **Secondary:** #C4973F (Faith Gold)
- **Background:** #F5F5F5
- **Error:** #D82424 (for badges)

### Typography
- App bar title: 18sp, FontWeight.w600
- Tab labels: 10sp
- Badge text: Dynamic based on size

### Spacing
- Uses AppSpacings constants for consistency
- Touch targets minimum 48x48 logical pixels
- Proper padding for accessibility

## 🔧 Integration with GetX

### Controller Example
```dart
class NavigationController extends GetxController {
  final currentIndex = 0.obs;
  final cartCount = 0.obs;
  final notificationCount = 0.obs;
  
  void changeTab(int index) {
    currentIndex.value = index;
  }
  
  void updateCartCount(int count) {
    cartCount.value = count;
  }
}
```

### Binding Example
```dart
class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => NavigationController());
  }
}
```

## ♿ Accessibility Features

All widgets include:
- Semantic labels for screen readers
- Proper contrast ratios (WCAG 2.2 AA)
- Touch targets ≥48x48 logical pixels
- Focus indicators
- Navigation hints

## 📱 Responsive Design

- Adapts to different screen sizes
- Supports both portrait and landscape
- Safe area handling
- Flexible height adjustments

## 🚀 Performance Optimizations

- Const constructors where possible
- Efficient rebuilds with Obx
- Lazy loading of images
- Smooth animations (200ms transitions)

## 📋 Requirements

- Flutter 3.32.4+
- Dart 3.8.1+
- GetX 4.6.5+
- Material 3 support

## 🧪 Testing

Each widget should be tested for:
- Visual appearance (golden tests)
- User interactions
- Badge count updates
- Navigation callbacks
- Accessibility compliance

## 📁 File Structure

```
lib/src/modules/global_widgets/widgets/navigation/
├── custom_app_bar.dart
├── custom_bottom_nav_bar.dart
├── navigation_badge.dart
├── tab_icon.dart
├── navigation_exports.dart
├── example_usage.dart
└── README.md
```

## 🤝 Contributing

When modifying navigation widgets:
1. Maintain Material 3 design principles
2. Ensure GetX integration compatibility
3. Update accessibility features
4. Test on multiple devices
5. Document changes

## 📄 License

Part of the AdventCircle application - Faith. Community. Connected.