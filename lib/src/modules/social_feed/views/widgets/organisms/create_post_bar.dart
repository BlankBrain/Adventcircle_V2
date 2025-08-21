import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/app_export.dart';
import '../atoms/user_avatar.dart';

/// Quick post creation bar widget for social feed
/// 
/// Provides a convenient entry point for creating new posts directly from the feed.
/// Features user avatar, placeholder text, and quick action buttons for media.
/// 
/// Features:
/// - User avatar display
/// - Tap-to-create functionality
/// - Quick media action buttons
/// - Responsive design
/// - Smooth animations
/// 
/// Example usage:
/// ```dart
/// CreatePostBar(
///   userAvatar: currentUser.avatarUrl,
///   userName: currentUser.name,
///   onTap: () => Get.toNamed(AppRoutes.createPost),
///   onImageTap: () => Get.toNamed(AppRoutes.createPost, arguments: {'openGallery': true}),
///   onVideoTap: () => Get.toNamed(AppRoutes.createPost, arguments: {'openVideo': true}),
///   placeholder: 'Share your thoughts...',
/// )
/// ```
class CreatePostBar extends StatelessWidget {
  final String userAvatar;
  final String userName;
  final VoidCallback onTap;
  final VoidCallback? onImageTap;
  final VoidCallback? onVideoTap;
  final VoidCallback? onEventTap;
  final String placeholder;
  final EdgeInsets? margin;
  final bool showQuickActions;
  
  const CreatePostBar({
    Key? key,
    required this.userAvatar,
    required this.userName,
    required this.onTap,
    this.onImageTap,
    this.onVideoTap,
    this.onEventTap,
    this.placeholder = 'Share your thoughts...',
    this.margin,
    this.showQuickActions = true,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Create a new post',
      child: Container(
        margin: margin ?? EdgeInsets.symmetric(
          horizontal: AppSpacings.md,
          vertical: AppSpacings.sm,
        ),
        child: Material(
          color: AppColors.surface,
          borderRadius: AppSpacings.borderRadiusMd,
          elevation: 2,
          shadowColor: AppColors.shadowLight,
          child: InkWell(
            onTap: onTap,
            borderRadius: AppSpacings.borderRadiusMd,
            child: Container(
              padding: const EdgeInsets.all(AppSpacings.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: AppSpacings.borderRadiusMd,
              ),
              child: Column(
                children: [
                  // Main Input Area
                  Row(
                    children: [
                      // User Avatar
                      UserAvatar(
                        imageUrl: userAvatar,
                        name: userName ?? "User",
                        size: AvatarSize.small,
                        onTap: null, // No action on avatar in create bar
                      ),
                      SizedBox(width: AppSpacings.sm),
                      
                      // Placeholder Text Field
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacings.md,
                            vertical: AppSpacings.sm,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: AppColors.divider,
                              width: 1,
                            ),
                          ),
                          child: Text(
                            placeholder,
                            style: TextStyle(
                              fontSize: AppTextSizes.sizeMd,
                              color: AppColors.textHint,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  // Quick Action Buttons
                  if (showQuickActions) ...[
                    SizedBox(height: AppSpacings.sm),
                    Divider(
                      color: AppColors.divider,
                      thickness: 0.5,
                      height: 1,
                    ),
                    SizedBox(height: AppSpacings.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Image Button
                        _QuickActionButton(
                          icon: Icons.photo_library_outlined,
                          label: 'Photo',
                          color: AppColors.success,
                          onTap: onImageTap ?? onTap,
                        ),
                        
                        // Video Button
                        _QuickActionButton(
                          icon: Icons.videocam_outlined,
                          label: 'Video',
                          color: AppColors.error,
                          onTap: onVideoTap ?? onTap,
                        ),
                        
                        // Event Button
                        _QuickActionButton(
                          icon: Icons.event_outlined,
                          label: 'Event',
                          color: AppColors.primary,
                          onTap: onEventTap ?? onTap,
                        ),
                        
                        // Prayer Button
                        _QuickActionButton(
                          icon: Icons.favorite_outline,
                          label: 'Prayer',
                          color: AppColors.secondary,
                          onTap: onTap,
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Quick action button widget for create post bar
class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  
  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacings.sm,
          vertical: AppSpacings.xs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: color,
            ),
            SizedBox(width: AppSpacings.xxs),
            Text(
              label,
              style: TextStyle(
                fontSize: AppTextSizes.sizeSm,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}