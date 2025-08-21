This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

AdventCircle is a comprehensive digital ecosystem for the global Seventh-day Adventist (SDA) community. The platform connects members, churches, and leadership hierarchies while fostering internal trade, spiritual development, and communication within the SDA network.

**Tagline:** Faith. Community. Connected.

*Tech Stack:*
- Flutter 3.32.4 / Dart 3.8.1
- GetX for state management and routing
- Hive for local storage
- Dio for HTTP networking
- Material 3 design principles
- Google Maps integration for church finder
- Payment gateway integration for tithes/donations

## Development Commands

### Essential Commands
bash
# Install dependencies
flutter pub get

# Run the app (debug mode)
flutter run

# Run on specific device
flutter devices                     # List available devices
flutter run -d [device_id]          # Run on specific device

# Build commands
flutter build apk --release         # Android APK
flutter build appbundle --release   # Android App Bundle
flutter build ios --release         # iOS (requires macOS with Xcode)
flutter build web                   # Web version

# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Code quality
flutter analyze                     # Analyze code for issues
dart format lib/ --line-length 120  # Format code
dart fix --apply                    # Apply automated fixes

# Testing
flutter test                        # Run all tests
flutter test --coverage            # Generate coverage report
flutter test test/specific_test.dart  # Run specific test
flutter test --name "test description"  # Run test by name

# Package management
flutter pub outdated               # Check for outdated packages
flutter pub upgrade                # Upgrade packages
flutter pub upgrade --major-versions  # Upgrade to latest major versions


### Development Workflow
bash
# Before committing
flutter analyze
flutter test
dart format lib/ --line-length 120

# Generate app icons
flutter pub run flutter_launcher_icons:main

# Check for unused imports
./find_unused_imports.sh  # Custom script in project root


## Architecture Pattern: MVC+S with GetX

### Core Architecture Principles
1. *Separation of Concerns*: Clear separation between UI, business logic, and data
2. *Reactive State Management*: Using GetX observables for reactive programming
3. *Dependency Injection*: Service locator pattern via GetX bindings
4. *Clean Code*: Small, focused classes with single responsibilities

### Directory Structure

lib/
├── main.dart                      # App entry point
└── src/
    ├── core/                      # Core functionality
    │   ├── constants/             # App-wide constants
    │   │   ├── app_config.dart   # Keys and environment config
    │   │   ├── colors.dart       # Color palette
    │   │   ├── app_spacings.dart # Spacing constants
    │   │   ├── app_text_sizes.dart # Typography sizes
    │   │   └── app_icons.dart    # Icon mappings
    │   ├── enums/                 # Application enums
    │   ├── reusableComponents/    # Shared granular widgets
    │   ├── utils/                 # Helper functions
    │   └── app_export.dart        # Central export file
    │
    ├── data/                      # Data layer
    │   ├── api/                  # container, service, endpoints (micro-service)
    │   ├── dataSource/           # 
    │   │   ├── local/            # local dataset
    │   │   └── remote/           # remote interceptor with robust network execption handling
    │   ├── dummy_dataset/        # Mock data for development
    │   ├── repositories/         # Data repositories
    │   └── services/             # Business services
    │       ├── cart_service.dart # Shopping cart management
    │       └── api_service.dart  # API communication
    │
    ├── models/                    # Data models
    │   ├── base/                  # Base model classes
    │   ├── hierarchy/             # Church hierarchy models
    │   │   ├── church_model.dart
    │   │   ├── conference_model.dart
    │   │   ├── union_model.dart
    │   │   └── division_model.dart
    │   ├── marketplace/           # Marketplace models
    │   │   ├── vendor_profile_model.dart
    │   │   ├── service_listing_model.dart
    │   │   └── product_model.dart
    │   ├── donations/             # Donation models
    │   │   └── donation_model.dart
    │   └── remote_response/       # API response models
    │       ├── post_model.dart
    │       ├── event_model.dart
    │       └── user_model.dart
    │
    ├── modules/                   # Feature modules
    │   ├── global_widgets/        # Shared widgets across modules
    │   ├── hierarchy/             # SDA organizational structure
    │   │   ├── bindings/          # Hierarchy module bindings
    │   │   ├── controllers/       # Hierarchy controllers
    │   │   └── views/             # Dashboard views for each level
    │   ├── auth/                  # Authentication with member verification
    │   ├── messaging/             # Chat, group chat, broadcasts
    │   ├── church_finder/         # Map-based church discovery
    │   ├── marketplace/           # Services & products marketplace
    │   ├── spiritual_resources/   # Bible, Hymnal, EGW, Sabbath School
    │   ├── tithe_donations/       # Payment processing for tithes
    │   ├── social_feed/           # Church social media pages
    │   ├── news_banners/          # Publications & announcements
    │   └── profile/               # User profile with service listings
    │
    ├── routes/                    # Navigation
    │   ├── app_routes.dart       # Route constants
    │   └── app_pages.dart        # Route configurations
    │
    ├── theme/                     # Theming
    │   ├── controller/           # Theme state management
    │   └── theme_data/           # Theme definitions
    │
    └── localization/             # Internationalization
        ├── app_localization.dart
        └── [language_codes]/     # Translation files

    
## GetX State Management Patterns

### Controller Pattern
dart
class FeatureController extends GetxController {
  // Observable state
  final items = <Model>[].obs;
  final isLoading = false.obs;
  final selectedItem = Rxn<Model>();
  
  // Services (injected)
  final ApiService _apiService = Get.find();
  
  @override
  void onInit() {
    super.onInit();
    loadData();
  }
  
  Future<void> loadData() async {
    try {
      isLoading.value = true;
      final data = await _apiService.fetchData();
      items.assignAll(data);
    } catch (e) {
      //logger error log
    } finally {
      isLoading.value = false;
    }
  }
  
  @override
  void onClose() {
    // Cleanup resources
    super.onClose();
  }
}


### View Pattern
dart
class FeatureView extends GetView<FeatureController> {
  const FeatureView({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return const LoadingWidget();
        }
        return ListView.builder(
          itemCount: controller.items.length,
          itemBuilder: (context, index) {
            return ItemCard(item: controller.items[index]);
          },
        );
      }),
    );
  }
}


### Binding Pattern
dart
class FeatureBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FeatureController>(() => FeatureController());
  }
}


## Widget Guidelines

### Widget Composition Rules
1. *Single Responsibility*: Each widget should have one clear purpose
2. *Const Constructors*: Use const wherever possible for performance
3. *Stateless by Default*: Only use StatefulWidget when necessary
4. *Composition over Inheritance*: Build complex UIs from simple widgets

### Widget Best Practices
dart
// GOOD: Small, focused widget
class UserAvatar extends StatelessWidget {
  final String imageUrl;
  final double size;
  
  const UserAvatar({
    Key? key,
    required this.imageUrl,
    this.size = 40,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }
}

// BAD: Large, unfocused widget with multiple responsibilities


## Performance Optimization

### List Performance
dart
// Use ListView.builder for large lists
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)

// Add keys for stateful widgets in lists
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(
    key: ValueKey(items[index].id),
    item: items[index],
  ),
)


### Image Optimization
- Use CachedNetworkImage for network images
- Implement proper placeholder and error widgets
- Use appropriate image formats (WebP for Android, HEIC for iOS)
- Resize images before uploading

### State Management Performance
- Use .obs sparingly - only for values that actually change
- Use GetBuilder for non-reactive updates
- Dispose controllers properly to prevent memory leaks
- Use ever, once, debounce for reactive programming

## Error Handling Patterns

### API Error Handling
dart
Future<void> fetchData() async {
  try {
    isLoading.value = true;
    final response = await _apiService.getData();
    // Handle success
  } on DioError catch (e) {
    _handleDioError(e);
  } catch (e) {
      //logger error log
  } finally {
    isLoading.value = false;
  }
}

void _handleDioError(DioError error) {
  switch (error.type) {
    case DioErrorType.connectTimeout:
      Get.snackbar('Error', 'Connection timeout');
      break;
    case DioErrorType.response:
      final message = error.response?.data['message'] ?? 'Server error';
      Get.snackbar('Error', message);
      break;
    default:
      Get.snackbar('Error', 'Network error occurred');
  }
}


## Testing Strategy

### Test Organization

test/
├── unit/                 # Business logic tests
│   ├── controllers/     # Controller tests
│   ├── services/        # Service tests
│   └── models/          # Model tests
├── widget/              # UI component tests
│   ├── screens/         # Screen tests
│   └── components/      # Widget tests
└── integration/         # End-to-end tests


### Testing Guidelines
1. *Unit Tests*: Test all controllers and services
2. *Widget Tests*: Test critical UI components
3. *Integration Tests*: Test complete user flows
4. *Mock Dependencies*: Use GetX testing utilities
5. *Test Coverage*: Aim for >80% coverage on business logic

### Example Test
dart
void main() {
  late ProductsController controller;
  late MockApiService mockApiService;

  setUp(() {
    mockApiService = MockApiService();
    Get.put<ApiService>(mockApiService);
    controller = ProductsController();
  });

  tearDown(() {
    Get.reset();
  });

  test('loadProducts updates products list', () async {
    // Arrange
    final mockProducts = [Product(id: 1, name: 'Test')];
    when(mockApiService.getProducts()).thenAnswer((_) async => mockProducts);
    
    // Act
    await controller.loadProducts();
    
    // Assert
    expect(controller.products, equals(mockProducts));
    expect(controller.isLoading.value, false);
  });
}


## Localization

### Adding Translations
1. Add translation keys to lib/src/localization/en_us/en_us_translations.dart
2. Add corresponding translations to other language files
3. Use translations in code: 'key'.tr

### Supported Languages
- English (en_US) - Default
- Arabic (ar_AE)
- Spanish (es_SP)
- French (fr_FR)
- German (gr_DE)
- Hindi (hi_SK)

## Code Quality Checklist

Before committing code, ensure:
- [ ] Code passes flutter analyze without warnings
- [ ] Code is formatted with dart format
- [ ] All tests pass with flutter test
- [ ] New features have corresponding tests
- [ ] Complex logic has inline documentation
- [ ] No hardcoded strings (use constants or translations)
- [ ] No print statements in production code
- [ ] Proper error handling implemented
- [ ] Performance considerations addressed
- [ ] Accessibility features implemented (semantics labels)

## Common Patterns & Solutions

### Navigation with Parameters
dart
// Navigate with parameters
Get.toNamed(
  AppRoutes.productDetails,
  arguments: {'productId': product.id},
);

// Receive parameters
final productId = Get.arguments['productId'];


### Form Validation
dart
class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Invalid email format';
    }
    return null;
  }
  
  void submit() {
    if (formKey.currentState!.validate()) {
      // Process form
    }
  }
}


### Reactive Lists with Search
dart
class SearchController extends GetxController {
  final allItems = <Item>[].obs;
  final filteredItems = <Item>[].obs;
  final searchQuery = ''.obs;
  
  @override
  void onInit() {
    super.onInit();
    // React to search query changes
    debounce(
      searchQuery,
      (_) => filterItems(),
      time: Duration(milliseconds: 300),
    );
  }
  
  void filterItems() {
    if (searchQuery.value.isEmpty) {
      filteredItems.assignAll(allItems);
    } else {
      filteredItems.assignAll(
        allItems.where((item) =>
          item.name.toLowerCase().contains(searchQuery.value.toLowerCase())
        ).toList(),
      );
    }
  }
}


## Core Features & Modules

### 1. Hierarchy & Profiles
- **Purpose**: Reflect SDA church structure with role-based access
- **Entities**: General Conference → Division → Union → Conference → Local Church → Member
- **Features**: Entity dashboards, editable profiles, admin controls

### 2. Member Account System
- **Member Verification**: Secure onboarding with church validation
- **Service Listings**: Professional services (Plumber, Electrician, Lawyer, etc.)
- **Transaction History**: Orders and donations tracking

### 3. Messaging System
- **One-to-one Chat**: Direct messaging between members
- **Group Chats**: Department and ministry groups
- **Broadcasts**: Admin announcements by hierarchy level

### 4. Find a Church Near Me
- **Map Integration**: Google Maps with church pins
- **Church Details**: Address, worship times, leadership contacts
- **Check-in Feature**: Visit tracking for members

### 5. Marketplace
- **Amazon-like Experience**: Browse, search, filter
- **Categories**: Services and Products
- **Vendor Profiles**: Member-only sellers
- **Full E-commerce**: Cart, checkout, ratings, delivery

### 6. Spiritual Resources
- **Daily Bible**: Readable, searchable, audio support
- **Sabbath School**: Quarterly lessons
- **Advent Hymnal**: With MIDI playback
- **EGW Library**: Ellen G. White writings
- **28 Fundamental Beliefs**: Interactive learning

### 7. Donation & Tithe Module
- **Flexible Giving**: Global/local initiatives
- **Tithe Management**: Return tithe and offerings
- **Recurring Payments**: Automated giving
- **Split Percentages**: Configurable distribution (60% local, 40% conference)

### 8. Church Social Media
- **Content Sharing**: Photos, videos, events
- **Engagement**: Like, comment, share
- **Moderation**: Admin tools for content management

### 9. News & Banners
- **Rotating Banners**: Featured content
- **Adventist World**: Publications integration
- **Announcements**: From GC or Divisions

## Design System

### Brand Colors
- **Primary Blue**: #18457A (Adventist emblem)
- **Faith Gold**: #C4973F (CTAs and accents)
- **Success Green**: #3AA961
- **Error Red**: #D82424

### Design Principles
1. **Hierarchy Mirrors Church Structure**: Visual flow reinforces organizational levels
2. **One-Tap Fellowship**: < 3 taps for critical actions
3. **Trust by Design**: Verification badges, scripture references
4. **Mobile-First**: 70% of users are mobile-only
5. **Inclusive & Accessible**: WCAG 2.2 AA compliance

## Development Phases

### Phase 1: Project Setup & Wireframing (Current)
- ✅ Module directory structure
- ✅ Placeholder files with TODOs
- ✅ Brand colors integration
- ✅ Model structure setup
- ✅ Routes configuration
- ✅ Enum definitions
- ✅ Wireframe documentation

### Phase 2: Core Infrastructure
- Authentication with member verification
- Hierarchy system implementation
- Base API integration
- Local storage setup

### Phase 3: Essential Features
- Church finder with maps
- Basic messaging
- Member profiles
- Church dashboards

### Phase 4: Marketplace & Donations
- Service listings
- Product catalog
- Payment integration
- Tithe calculator

### Phase 5: Spiritual Resources
- Bible reader
- Hymnal player
- Sabbath School lessons
- EGW library

### Phase 6: Social & Community
- Church social feeds
- News integration
- Event management
- Group features

## Platform-Specific Considerations

### iOS
- Ensure Info.plist has proper permissions
- Test on both iPhone and iPad
- Handle notch and safe areas properly

### Android
- Target API level 33+ for latest features
- Handle back button navigation properly
- Test on various screen sizes

### Web (if applicable)
- Ensure responsive design
- Handle browser navigation
- Optimize bundle size

## Important Conventions

1. *File Naming*: Use snake_case for file names
2. *Class Naming*: Use PascalCase for classes
3. *Variable Naming*: Use camelCase for variables
4. *Constant Naming*: Use camelCase for constants, UPPER_CASE for environment variables
5. *Private Members*: Prefix with underscore (_)
6. *Async Methods*: Always handle errors and show user feedback
7. *Comments*: Add comments only for complex logic, not obvious code
8. *TODOs*: Use // TODO(username): description format

## Debugging Tips

bash
# View logs
flutter logs

# Run in verbose mode
flutter run -v

# Profile mode for performance testing
flutter run --profile

# Debug layout issues
debugPaintSizeEnabled = true;  # In code

# Network debugging with Dio
dio.interceptors.add(LogInterceptor(
  requestBody: true,
  responseBody: true,
));


## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [GetX Documentation](https://pub.dev/packages/get)
- [Material 3 Guidelines](https://m3.material.io/)
- [Flutter Performance Best Practices](https://flutter.dev/docs/perf/best-practices)