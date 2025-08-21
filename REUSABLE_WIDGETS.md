# Reusable Flutter Widgets Documentation

This file provides comprehensive guidance for creating, organizing, and maintaining reusable Flutter widgets in the AdventCircle project.

## Overview

Reusable widgets are the building blocks of our Flutter application. They promote code reusability, consistency, and maintainability across the entire project. This guide establishes patterns and best practices for creating widgets that can be shared across different modules and features.

*Core Principles:*
- Single Responsibility Principle (SRP)
- Composition over Inheritance
- Immutability and const constructors
- Platform-agnostic design
- Accessibility-first approach

## Widget Categories

### 1. Atomic Widgets (Smallest Units)
Located in: `lib/src/core/reusableComponents/atoms/`

These are the smallest, indivisible UI components that cannot be broken down further.

```
atoms/
├── buttons/
│   ├── primary_button.dart
│   ├── secondary_button.dart
│   ├── icon_button_custom.dart
│   └── floating_action_button_custom.dart
├── inputs/
│   ├── text_field_custom.dart
│   ├── password_field.dart
│   ├── search_field.dart
│   └── dropdown_field.dart
├── display/
│   ├── avatar_widget.dart
│   ├── badge_widget.dart
│   ├── chip_custom.dart
│   └── icon_wrapper.dart
└── feedback/
    ├── loading_indicator.dart
    ├── empty_state.dart
    ├── error_widget_custom.dart
    └── progress_bar_custom.dart
```

### 2. Molecular Widgets (Combinations)
Located in: `lib/src/core/reusableComponents/molecules/`

Combinations of atomic widgets that form more complex, but still generic components.

```
molecules/
├── cards/
│   ├── info_card.dart
│   ├── action_card.dart
│   └── media_card.dart
├── lists/
│   ├── list_tile_custom.dart
│   ├── expandable_list_item.dart
│   └── swipeable_list_item.dart
├── forms/
│   ├── form_field_wrapper.dart
│   ├── input_with_label.dart
│   └── validated_input.dart
└── navigation/
    ├── tab_bar_custom.dart
    ├── bottom_nav_custom.dart
    └── breadcrumb_widget.dart
```

### 3. Organism Widgets (Complex Components)
Located in: `lib/src/core/reusableComponents/organisms/`

Complex, self-contained components that combine multiple molecules and atoms.

```
organisms/
├── dialogs/
│   ├── confirmation_dialog.dart
│   ├── input_dialog.dart
│   └── info_dialog.dart
├── sheets/
│   ├── bottom_sheet_custom.dart
│   ├── filter_sheet.dart
│   └── action_sheet.dart
├── overlays/
│   ├── tooltip_custom.dart
│   ├── popup_menu_custom.dart
│   └── overlay_loading.dart
└── complex/
    ├── data_table_custom.dart
    ├── calendar_widget.dart
    └── image_gallery.dart
```

## Widget Creation Guidelines

### Basic Widget Template

```dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_export.dart';

/// A reusable [WidgetName] that displays [purpose].
/// 
/// This widget is used across the app to [specific use case].
/// 
/// Example:
/// ```dart
/// WidgetName(
///   property: value,
///   onAction: () => handleAction(),
/// )
/// ```
class WidgetName extends StatelessWidget {
  /// Primary property description
  final String property;
  
  /// Callback executed when [action occurs]
  final VoidCallback? onAction;
  
  /// Controls whether the widget is enabled
  final bool enabled;
  
  /// Optional custom styling
  final WidgetStyle? style;
  
  const WidgetName({
    Key? key,
    required this.property,
    this.onAction,
    this.enabled = true,
    this.style,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final effectiveStyle = style ?? WidgetStyle.defaultStyle();
    
    return // Widget implementation
  }
}

/// Configuration class for [WidgetName] styling
class WidgetStyle {
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;
  
  const WidgetStyle({
    this.backgroundColor,
    this.padding,
    this.borderRadius,
  });
  
  factory WidgetStyle.defaultStyle() {
    return WidgetStyle(
      backgroundColor: AppColors.surface,
      padding: AppSpacings.medium,
      borderRadius: BorderRadius.circular(8),
    );
  }
}
```

### Stateful Widget Template

```dart
class StatefulWidgetName extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String>? onChanged;
  
  const StatefulWidgetName({
    Key? key,
    required this.initialValue,
    this.onChanged,
  }) : super(key: key);
  
  @override
  State<StatefulWidgetName> createState() => _StatefulWidgetNameState();
}

class _StatefulWidgetNameState extends State<StatefulWidgetName> {
  late String _currentValue;
  
  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
  }
  
  @override
  void didUpdateWidget(StatefulWidgetName oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialValue != widget.initialValue) {
      _currentValue = widget.initialValue;
    }
  }
  
  @override
  void dispose() {
    // Clean up resources
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return // Widget implementation
  }
}
```

## Common Reusable Widget Patterns

### 1. Custom Button Pattern

```dart
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final ButtonType type;
  final ButtonSize size;
  final bool isLoading;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  
  const CustomButton({
    Key? key,
    required this.label,
    this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.isLoading = false,
    this.leadingIcon,
    this.trailingIcon,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Material(
      color: _getBackgroundColor(),
      borderRadius: _getBorderRadius(),
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        borderRadius: _getBorderRadius(),
        child: Container(
          padding: _getPadding(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (leadingIcon != null && !isLoading) ...[
                leadingIcon!,
                SizedBox(width: AppSpacings.small),
              ],
              if (isLoading)
                SizedBox(
                  width: _getLoadingSize(),
                  height: _getLoadingSize(),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation(_getTextColor()),
                  ),
                )
              else
                Text(
                  label,
                  style: TextStyle(
                    color: _getTextColor(),
                    fontSize: _getFontSize(),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (trailingIcon != null && !isLoading) ...[
                SizedBox(width: AppSpacings.small),
                trailingIcon!,
              ],
            ],
          ),
        ),
      ),
    );
  }
  
  Color _getBackgroundColor() {
    switch (type) {
      case ButtonType.primary:
        return AppColors.primary;
      case ButtonType.secondary:
        return AppColors.secondary;
      case ButtonType.outline:
        return Colors.transparent;
      case ButtonType.text:
        return Colors.transparent;
    }
  }
  
  BorderRadius _getBorderRadius() {
    return BorderRadius.circular(size == ButtonSize.small ? 6 : 8);
  }
  
  EdgeInsets _getPadding() {
    switch (size) {
      case ButtonSize.small:
        return EdgeInsets.symmetric(horizontal: 12, vertical: 6);
      case ButtonSize.medium:
        return EdgeInsets.symmetric(horizontal: 16, vertical: 10);
      case ButtonSize.large:
        return EdgeInsets.symmetric(horizontal: 20, vertical: 14);
    }
  }
  
  double _getFontSize() {
    switch (size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.large:
        return 18;
    }
  }
  
  double _getLoadingSize() {
    switch (size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 18;
      case ButtonSize.large:
        return 22;
    }
  }
  
  Color _getTextColor() {
    switch (type) {
      case ButtonType.primary:
        return Colors.white;
      case ButtonType.secondary:
        return AppColors.textPrimary;
      case ButtonType.outline:
        return AppColors.primary;
      case ButtonType.text:
        return AppColors.primary;
    }
  }
}

enum ButtonType { primary, secondary, outline, text }
enum ButtonSize { small, medium, large }
```

### 2. Custom Input Field Pattern

```dart
class CustomTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  final int? maxLength;
  final bool enabled;
  final FocusNode? focusNode;
  
  const CustomTextField({
    Key? key,
    this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.onChanged,
    this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.focusNode,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: TextStyle(
              fontSize: AppTextSizes.small,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: AppSpacings.tiny),
        ],
        TextFormField(
          controller: controller,
          onChanged: onChanged,
          validator: validator,
          keyboardType: keyboardType,
          obscureText: obscureText,
          maxLines: obscureText ? 1 : maxLines,
          maxLength: maxLength,
          enabled: enabled,
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: hint,
            errorText: errorText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: enabled ? AppColors.inputBackground : AppColors.disabled,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.primary, width: 2),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.error),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacings.medium,
              vertical: AppSpacings.small,
            ),
          ),
        ),
      ],
    );
  }
}
```

### 3. Custom Card Pattern

```dart
class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final double? elevation;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final Border? border;
  
  const CustomCard({
    Key? key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.elevation = 1,
    this.borderRadius,
    this.onTap,
    this.border,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final card = Container(
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.cardBackground,
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        border: border,
        boxShadow: elevation != null && elevation! > 0
            ? [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05 * elevation!),
                  blurRadius: 4 * elevation!,
                  offset: Offset(0, 2 * elevation!),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(12),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: padding ?? AppSpacings.medium,
              child: child,
            ),
          ),
        ),
      ),
    );
    
    return card;
  }
}
```

### 4. Loading State Pattern

```dart
class LoadingWidget extends StatelessWidget {
  final String? message;
  final double size;
  final Color? color;
  final LoadingType type;
  
  const LoadingWidget({
    Key? key,
    this.message,
    this.size = 40,
    this.color,
    this.type = LoadingType.circular,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLoader(),
          if (message != null) ...[
            SizedBox(height: AppSpacings.medium),
            Text(
              message!,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: AppTextSizes.small,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
  
  Widget _buildLoader() {
    switch (type) {
      case LoadingType.circular:
        return SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation(
              color ?? AppColors.primary,
            ),
          ),
        );
      case LoadingType.linear:
        return SizedBox(
          width: size * 3,
          child: LinearProgressIndicator(
            valueColor: AlwaysStoppedAnimation(
              color ?? AppColors.primary,
            ),
          ),
        );
      case LoadingType.dots:
        return _buildDotsLoader();
    }
  }
  
  Widget _buildDotsLoader() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: 2),
          width: size / 4,
          height: size / 4,
          decoration: BoxDecoration(
            color: color ?? AppColors.primary,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}

enum LoadingType { circular, linear, dots }
```

### 5. Empty State Pattern

```dart
class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String? description;
  final Widget? icon;
  final String? actionLabel;
  final VoidCallback? onAction;
  final EmptyStateType type;
  
  const EmptyStateWidget({
    Key? key,
    required this.title,
    this.description,
    this.icon,
    this.actionLabel,
    this.onAction,
    this.type = EmptyStateType.generic,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacings.large,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon ?? _getDefaultIcon(),
            SizedBox(height: AppSpacings.large),
            Text(
              title,
              style: TextStyle(
                fontSize: AppTextSizes.large,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            if (description != null) ...[
              SizedBox(height: AppSpacings.small),
              Text(
                description!,
                style: TextStyle(
                  fontSize: AppTextSizes.medium,
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: AppSpacings.large),
              CustomButton(
                label: actionLabel!,
                onPressed: onAction,
                type: ButtonType.primary,
              ),
            ],
          ],
        ),
      ),
    );
  }
  
  Widget _getDefaultIcon() {
    IconData iconData;
    switch (type) {
      case EmptyStateType.search:
        iconData = Icons.search_off;
        break;
      case EmptyStateType.error:
        iconData = Icons.error_outline;
        break;
      case EmptyStateType.noData:
        iconData = Icons.inbox;
        break;
      case EmptyStateType.generic:
      default:
        iconData = Icons.hourglass_empty;
    }
    
    return Icon(
      iconData,
      size: 64,
      color: AppColors.textSecondary.withOpacity(0.5),
    );
  }
}

enum EmptyStateType { generic, search, error, noData }
```

## Responsive Design Patterns

### Responsive Builder Widget

```dart
class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  
  const ResponsiveBuilder({
    Key? key,
    required this.mobile,
    this.tablet,
    this.desktop,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 1024) {
          return desktop ?? tablet ?? mobile;
        } else if (constraints.maxWidth >= 768) {
          return tablet ?? mobile;
        }
        return mobile;
      },
    );
  }
}
```

### Adaptive Padding Widget

```dart
class AdaptivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? mobilePadding;
  final EdgeInsetsGeometry? tabletPadding;
  final EdgeInsetsGeometry? desktopPadding;
  
  const AdaptivePadding({
    Key? key,
    required this.child,
    this.mobilePadding,
    this.tabletPadding,
    this.desktopPadding,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      mobile: Padding(
        padding: mobilePadding ?? AppSpacings.medium,
        child: child,
      ),
      tablet: Padding(
        padding: tabletPadding ?? AppSpacings.large,
        child: child,
      ),
      desktop: Padding(
        padding: desktopPadding ?? AppSpacings.xlarge,
        child: child,
      ),
    );
  }
}
```

## Accessibility Guidelines

### Required Accessibility Features

```dart
class AccessibleWidget extends StatelessWidget {
  final Widget child;
  final String semanticLabel;
  final bool excludeFromSemantics;
  
  const AccessibleWidget({
    Key? key,
    required this.child,
    required this.semanticLabel,
    this.excludeFromSemantics = false,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      excludeSemantics: excludeFromSemantics,
      child: child,
    );
  }
}
```

### Accessibility Checklist
- [ ] All interactive widgets have semantic labels
- [ ] Images have descriptions
- [ ] Contrast ratios meet WCAG standards (4.5:1 for normal text, 3:1 for large text)
- [ ] Touch targets are at least 48x48 logical pixels
- [ ] Focus indicators are visible
- [ ] Screen reader navigation works properly
- [ ] Animations respect reduced motion preferences

## Performance Optimization

### Widget Performance Rules

1. **Use const constructors wherever possible**
```dart
// GOOD
const CustomWidget(title: 'Static Title');

// BAD
CustomWidget(title: 'Static Title');
```

2. **Minimize widget rebuilds**
```dart
class OptimizedWidget extends StatelessWidget {
  const OptimizedWidget({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const StaticHeader(), // Won't rebuild
        DynamicContent(),     // Only this rebuilds
      ],
    );
  }
}
```

3. **Use keys appropriately in lists**
```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    return ItemWidget(
      key: ValueKey(items[index].id), // Preserve state
      item: items[index],
    );
  },
);
```

4. **Lazy load heavy widgets**
```dart
class LazyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.delayed(Duration.zero),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return HeavyWidget();
        }
        return PlaceholderWidget();
      },
    );
  }
}
```

## Testing Reusable Widgets

### Widget Test Template

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  group('CustomButton Tests', () {
    testWidgets('displays label correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              label: 'Test Button',
              onPressed: () {},
            ),
          ),
        ),
      );
      
      expect(find.text('Test Button'), findsOneWidget);
    });
    
    testWidgets('triggers onPressed callback', (WidgetTester tester) async {
      bool pressed = false;
      
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              label: 'Test Button',
              onPressed: () => pressed = true,
            ),
          ),
        ),
      );
      
      await tester.tap(find.byType(CustomButton));
      expect(pressed, true);
    });
    
    testWidgets('shows loading state', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomButton(
              label: 'Test Button',
              isLoading: true,
            ),
          ),
        ),
      );
      
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Test Button'), findsNothing);
    });
  });
}
```

### Golden Test Template

```dart
void main() {
  testWidgets('CustomCard golden test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: CustomCard(
            child: Text('Card Content'),
          ),
        ),
      ),
    );
    
    await expectLater(
      find.byType(CustomCard),
      matchesGoldenFile('goldens/custom_card.png'),
    );
  });
}
```

## Documentation Standards

### Widget Documentation Template

```dart
/// A customizable button widget that follows Material Design principles.
/// 
/// This button provides various styling options through the [type] parameter
/// and can display loading states, icons, and custom content.
/// 
/// {@tool snippet}
/// 
/// This example shows a primary button with a leading icon:
/// 
/// ```dart
/// CustomButton(
///   label: 'Save',
///   leadingIcon: Icon(Icons.save),
///   onPressed: () {
///     // Handle save action
///   },
/// )
/// ```
/// {@end-tool}
/// 
/// See also:
/// 
///  * [CustomIconButton], for icon-only buttons
///  * [CustomTextButton], for text-only buttons
///  * [ButtonType], for available button styles
class CustomButton extends StatelessWidget {
  /// The text displayed on the button.
  /// 
  /// This is required and cannot be null.
  final String label;
  
  // ... rest of the implementation
}
```

## Widget Export Management

### Central Export File

```dart
// lib/src/core/reusableComponents/widgets_export.dart

// Atoms
export 'atoms/buttons/primary_button.dart';
export 'atoms/buttons/secondary_button.dart';
export 'atoms/inputs/text_field_custom.dart';
export 'atoms/display/avatar_widget.dart';
export 'atoms/feedback/loading_indicator.dart';

// Molecules
export 'molecules/cards/info_card.dart';
export 'molecules/lists/list_tile_custom.dart';
export 'molecules/forms/form_field_wrapper.dart';

// Organisms
export 'organisms/dialogs/confirmation_dialog.dart';
export 'organisms/sheets/bottom_sheet_custom.dart';
export 'organisms/complex/data_table_custom.dart';

// Utilities
export 'utils/responsive_builder.dart';
export 'utils/adaptive_padding.dart';
```

## Migration and Deprecation

### Deprecation Pattern

```dart
/// A button widget for primary actions.
/// 
/// **DEPRECATED**: Use [CustomButton] with [ButtonType.primary] instead.
/// This widget will be removed in version 2.0.0.
@Deprecated('Use CustomButton with ButtonType.primary instead. '
    'This feature was deprecated after v1.5.0.')
class PrimaryButton extends StatelessWidget {
  // Implementation that delegates to CustomButton
  const PrimaryButton({
    Key? key,
    required String label,
    VoidCallback? onPressed,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return CustomButton(
      label: label,
      onPressed: onPressed,
      type: ButtonType.primary,
    );
  }
}
```

## Quality Checklist

Before adding a reusable widget to the project:

- [ ] Widget follows single responsibility principle
- [ ] Uses const constructor where possible
- [ ] Has comprehensive documentation
- [ ] Includes usage examples in documentation
- [ ] Has appropriate default values
- [ ] Handles null safety properly
- [ ] Includes semantic labels for accessibility
- [ ] Has unit tests with >90% coverage
- [ ] Has golden tests for visual regression
- [ ] Follows naming conventions
- [ ] Is exported in the central export file
- [ ] Works across all target platforms
- [ ] Responsive design implemented
- [ ] Theme support included
- [ ] Error states handled gracefully
- [ ] Loading states implemented where needed
- [ ] Memory leaks prevented (dispose controllers)
- [ ] Performance optimized (avoid unnecessary rebuilds)

## Common Anti-Patterns to Avoid

### 1. God Widget
```dart
// BAD: Widget doing too many things
class EverythingWidget extends StatelessWidget {
  // 50+ properties
  // 1000+ lines of code
  // Multiple responsibilities
}

// GOOD: Separate concerns
class UserCard extends StatelessWidget {
  // Focused on displaying user info
}
class UserActions extends StatelessWidget {
  // Focused on user actions
}
```

### 2. Direct State Mutation
```dart
// BAD: Mutating state directly
class BadWidget extends StatefulWidget {
  List<String> items; // Mutable
}

// GOOD: Immutable properties
class GoodWidget extends StatelessWidget {
  final List<String> items; // Immutable
  const GoodWidget({required this.items});
}
```

### 3. Business Logic in Widgets
```dart
// BAD: API calls in widget
class BadWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Making API calls here
    ApiService.fetchData().then(...);
    return Container();
  }
}

// GOOD: Logic in controllers
class GoodWidget extends GetView<DataController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() => Text(controller.data.value));
  }
}
```

### 4. Inline Styles
```dart
// BAD: Hardcoded values
Container(
  padding: EdgeInsets.all(16),
  color: Color(0xFF2196F3),
)

// GOOD: Use theme and constants
Container(
  padding: AppSpacings.medium,
  color: AppColors.primary,
)
```

## Resources

- [Flutter Widget Catalog](https://flutter.dev/docs/development/ui/widgets)
- [Material Design Components](https://material.io/components)
- [Flutter Performance Best Practices](https://flutter.dev/docs/perf/best-practices)
- [Accessibility in Flutter](https://flutter.dev/docs/development/accessibility-and-localization/accessibility)
- [Widget Testing](https://flutter.dev/docs/cookbook/testing/widget/introduction)
- [GetX Pattern](https://github.com/jonataslaw/getx)
- [Flutter Responsive Design](https://flutter.dev/docs/development/ui/layout/adaptive-responsive)