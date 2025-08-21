import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/app_export.dart';

/// UserAvatar - A circular profile picture widget with online status indicator
/// 
/// Features:
/// - Circular image with customizable border
/// - Online status indicator (green dot)
/// - Fallback initials for missing images
/// - Size variants (small, medium, large)
/// - Loading state with shimmer effect
/// - Accessibility support
/// 
/// Example usage:
/// ```dart
/// UserAvatar(
///   imageUrl: user.profileImageUrl,
///   name: user.fullName,
///   size: AvatarSize.medium,
///   isOnline: user.isOnline,
///   onTap: () => navigateToProfile(user),
/// )
/// ```
enum AvatarSize {
  small(32.0),
  medium(48.0),
  large(64.0);

  final double size;
  const AvatarSize(this.size);
}

class UserAvatar extends StatelessWidget {
  /// URL of the user's profile image
  final String? imageUrl;
  
  /// User's full name (used for initials fallback)
  final String name;
  
  /// Avatar size variant
  final AvatarSize size;
  
  /// Whether to show online status indicator
  final bool isOnline;
  
  /// Whether to show border around avatar
  final bool showBorder;
  
  /// Border color (defaults to primary color)
  final Color? borderColor;
  
  /// Border width
  final double borderWidth;
  
  /// Callback when avatar is tapped
  final VoidCallback? onTap;
  
  /// Whether the avatar is in loading state
  final bool isLoading;

  const UserAvatar({
    super.key,
    this.imageUrl,
    required this.name,
    this.size = AvatarSize.medium,
    this.isOnline = false,
    this.showBorder = true,
    this.borderColor,
    this.borderWidth = 2.0,
    this.onTap,
    this.isLoading = false,
  });

  /// Generates initials from the user's name
  String _getInitials() {
    if (name.isEmpty) return '?';
    
    final nameParts = name.trim().split(' ');
    if (nameParts.length >= 2) {
      return '${nameParts[0][0]}${nameParts[1][0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }

  /// Generates a color based on the name for consistent avatar backgrounds
  Color _getBackgroundColor() {
    final hashCode = name.hashCode;
    final colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.success,
      const Color(0xFF9C27B0), // Purple
      const Color(0xFF673AB7), // Deep Purple
      const Color(0xFF3F51B5), // Indigo
      const Color(0xFF00BCD4), // Cyan
      const Color(0xFF009688), // Teal
    ];
    return colors[hashCode % colors.length];
  }

  @override
  Widget build(BuildContext context) {
    final avatarSize = size.size;
    final fontSize = avatarSize * 0.4;
    final statusSize = avatarSize * 0.25;
    final statusPosition = avatarSize * 0.7;

    return Semantics(
      label: 'Profile picture of $name${isOnline ? ', online' : ''}',
      button: onTap != null,
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: avatarSize,
          height: avatarSize,
          child: Stack(
            children: [
              // Avatar Container
              Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: showBorder
                      ? Border.all(
                          color: borderColor ?? AppColors.primary,
                          width: borderWidth,
                        )
                      : null,
                ),
                child: ClipOval(
                  child: isLoading
                      ? _buildShimmer()
                      : imageUrl != null && imageUrl!.isNotEmpty
                          ? _buildImage()
                          : _buildInitials(fontSize),
                ),
              ),
              
              // Online Status Indicator
              if (isOnline && !isLoading)
                Positioned(
                  right: 0,
                  bottom: statusPosition - avatarSize,
                  child: Container(
                    width: statusSize,
                    height: statusSize,
                    decoration: BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.shadow,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the shimmer loading effect
  Widget _buildShimmer() {
    return Shimmer.fromColors(
      baseColor: AppColors.greyLight,
      highlightColor: AppColors.white,
      child: Container(
        color: AppColors.greyLight,
      ),
    );
  }

  /// Builds the user's profile image
  Widget _buildImage() {
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      fit: BoxFit.cover,
      placeholder: (context, url) => _buildShimmer(),
      errorWidget: (context, url, error) => _buildInitials(size.size * 0.4),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 300),
    );
  }

  /// Builds the initials fallback
  Widget _buildInitials(double fontSize) {
    return Container(
      color: _getBackgroundColor(),
      child: Center(
        child: Text(
          _getInitials(),
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}