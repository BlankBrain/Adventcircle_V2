# AdventCircle Social Feed Atomic Widgets

Production-ready atomic components for the AdventCircle social feed, following Material 3 design principles and GetX state management patterns.

## Overview

These atomic widgets form the foundation of the AdventCircle social feed UI. Each widget is designed to be:
- **Reusable**: Can be used across different parts of the application
- **Accessible**: Full WCAG 2.2 AA compliance with semantic labels
- **Performant**: Optimized with const constructors and lazy loading
- **Customizable**: Flexible properties for different use cases
- **Faith-centered**: Designed specifically for the SDA community context

## Widget Catalog

### 1. UserAvatar

A circular profile picture widget with online status indicator.

**Features:**
- Three size variants (small: 32px, medium: 48px, large: 64px)
- Online status indicator (green dot)
- Fallback to user initials when image unavailable
- Consistent color generation based on username
- Loading state with shimmer effect
- Customizable border color and width

**Usage:**
```dart
UserAvatar(
  imageUrl: user.profileImageUrl,
  name: user.fullName,
  size: AvatarSize.medium,
  isOnline: user.isOnline,
  borderColor: AppColors.primary,
  onTap: () => navigateToProfile(user),
)
```

**Properties:**
| Property | Type | Default | Description |
|----------|------|---------|-------------|
| imageUrl | String? | null | URL of the profile image |
| name | String | required | User's full name (for initials) |
| size | AvatarSize | medium | Avatar size variant |
| isOnline | bool | false | Show online status indicator |
| showBorder | bool | true | Show border around avatar |
| borderColor | Color? | primary | Border color |
| borderWidth | double | 2.0 | Border width in pixels |
| onTap | VoidCallback? | null | Tap callback |
| isLoading | bool | false | Show loading state |

---

### 2. ActionButton

A customizable button for social interactions (like, comment, share, pray).

**Features:**
- Icon with optional text label
- Active/inactive states with animation
- Count display with smart formatting (1K, 1M)
- Loading state with shimmer
- Press animation with scale effect
- Customizable colors for different states

**Usage:**
```dart
ActionButton(
  icon: Icons.favorite_outline,
  activeIcon: Icons.favorite,
  label: 'Like',
  count: 42,
  isActive: isLiked,
  activeIconColor: AppColors.error,
  onPressed: () => toggleLike(),
)
```

**Properties:**
| Property | Type | Default | Description |
|----------|------|---------|-------------|
| icon | IconData | required | Default icon |
| activeIcon | IconData? | null | Icon when active |
| label | String? | null | Optional text label |
| count | int? | null | Count to display |
| isActive | bool | false | Active state |
| isLoading | bool | false | Loading state |
| onPressed | VoidCallback? | null | Press callback |
| iconColor | Color? | textSecondary | Inactive icon color |
| activeIconColor | Color? | primary | Active icon color |
| textColor | Color? | textSecondary | Text color |
| iconSize | double | 20.0 | Icon size |
| showZeroCount | bool | false | Show count when 0 |
| animate | bool | true | Enable animations |

---

### 3. TimestampWidget

A smart relative time display that auto-updates for recent times.

**Features:**
- Relative time formatting ("2 hours ago", "Yesterday")
- Auto-updates for times < 1 hour old
- Tap to show full date/time tooltip
- Customizable update intervals
- Optional icon display
- Flexible prefix/suffix text

**Usage:**
```dart
TimestampWidget(
  dateTime: post.createdAt,
  prefix: 'Posted',
  showIcon: true,
  onTap: () => showFullDate(),
)
```

**Properties:**
| Property | Type | Default | Description |
|----------|------|---------|-------------|
| dateTime | DateTime | required | The time to display |
| prefix | String? | null | Prefix text |
| suffix | String? | null | Suffix text |
| style | TextStyle? | null | Text style |
| autoUpdate | bool | true | Auto-update display |
| updateIntervalSeconds | int | 60 | Update interval |
| onTap | VoidCallback? | null | Tap callback |
| showIcon | bool | false | Show clock icon |
| icon | IconData? | access_time | Icon to display |
| iconSize | double | 14.0 | Icon size |

---

### 4. MediaThumbnail

A versatile media preview widget for images and videos.

**Features:**
- Lazy loading with CachedNetworkImage
- Video indicator with play button overlay
- Duration badge for videos
- Multiple images count overlay ("+3" style)
- Error state with fallback icon
- Blur overlay for sensitive content
- Customizable border radius
- Custom overlay support

**Usage:**
```dart
MediaThumbnail(
  imageUrl: media.thumbnailUrl,
  mediaType: MediaType.video,
  videoDuration: Duration(minutes: 2, seconds: 30),
  remainingCount: gallery.length - 1,
  borderRadius: 12.0,
  onTap: () => openMediaViewer(media),
)
```

**Properties:**
| Property | Type | Default | Description |
|----------|------|---------|-------------|
| imageUrl | String? | null | Thumbnail URL |
| mediaType | MediaType | image | Type of media |
| width | double? | null | Width |
| height | double? | null | Height |
| fit | BoxFit | cover | Image fit mode |
| borderRadius | double | 12.0 | Corner radius |
| remainingCount | int? | null | Additional media count |
| videoDuration | Duration? | null | Video duration |
| onTap | VoidCallback? | null | Tap callback |
| showLoadingIndicator | bool | true | Show loading shimmer |
| errorWidget | Widget? | null | Custom error widget |
| placeholderWidget | Widget? | null | Custom placeholder |
| blurred | bool | false | Apply blur effect |
| blurIntensity | double | 10.0 | Blur strength |
| customOverlay | Widget? | null | Custom overlay widget |

## Design System Integration

All widgets follow the AdventCircle design system:

### Colors
- **Primary Blue**: #18457A (Adventist emblem)
- **Faith Gold**: #C4973F (CTAs and accents)
- **Success Green**: #3AA961 (online status)
- **Error Red**: #D82424 (alerts)

### Typography
Uses AppTextSizes constants:
- sizeXxs: 10.0
- sizeXs: 12.0
- sizeSm: 14.0
- sizeMd: 16.0
- sizeLg: 18.0

### Spacing
Uses AppSpacings constants:
- xxs: 4.0
- xs: 8.0
- sm: 12.0
- md: 16.0
- lg: 24.0

## Accessibility Features

All widgets include:
1. **Semantic Labels**: Screen reader descriptions
2. **Touch Targets**: Minimum 48x48 logical pixels
3. **Contrast Ratios**: WCAG AA compliant
4. **Focus Indicators**: Visible keyboard navigation
5. **Motion Preferences**: Respects reduced motion settings

## Performance Optimizations

1. **Const Constructors**: Used wherever possible
2. **Lazy Loading**: Images load on demand
3. **Shimmer Effects**: Smooth loading states
4. **Efficient Rebuilds**: Minimal widget tree updates
5. **Memory Management**: Proper disposal of resources

## Testing

Each widget includes:
- Unit tests for logic
- Widget tests for UI behavior
- Golden tests for visual regression
- Accessibility tests
- Integration tests with GetX

## Import

```dart
// Import individual widgets
import 'package:adventcircle/src/modules/social_feed/views/widgets/atoms/user_avatar.dart';
import 'package:adventcircle/src/modules/social_feed/views/widgets/atoms/action_button.dart';
import 'package:adventcircle/src/modules/social_feed/views/widgets/atoms/timestamp_widget.dart';
import 'package:adventcircle/src/modules/social_feed/views/widgets/atoms/media_thumbnail.dart';

// Or import all at once
import 'package:adventcircle/src/modules/social_feed/views/widgets/atoms/atoms_export.dart';
```

## Example Implementation

See `sample_usage.dart` for comprehensive examples of how to use these widgets in real scenarios.

## Contributing

When creating new atomic widgets:
1. Follow the established patterns
2. Include comprehensive documentation
3. Add accessibility features
4. Write tests
5. Update this README

## Support

For questions or issues, contact the AdventCircle development team.