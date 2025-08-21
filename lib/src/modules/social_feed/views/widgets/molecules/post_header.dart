import 'package:flutter/material.dart';
import '../../../../../core/app_export.dart';

/// Post header widget displaying user information and menu
/// 
/// Shows user avatar, name with verification badge, timestamp, location,
/// and a three-dot menu button for post options.
/// 
/// Example usage:
/// ```dart
/// PostHeader(
///   userAvatar: 'https://example.com/avatar.jpg',
///   userName: 'John Doe',
///   isVerified: true,
///   timestamp: '12 April at 09:28 PM',
///   location: 'Central SDA Church',
///   onMenuTap: () => showPostOptions(),
///   onUserTap: () => navigateToProfile(),
/// )
/// ```
class PostHeader extends StatelessWidget {
  final String userAvatar;
  final String userName;
  final bool isVerified;
  final String timestamp;
  final String? location;
  final VoidCallback? onMenuTap;
  final VoidCallback? onUserTap;
  
  const PostHeader({
    Key? key,
    required this.userAvatar,
    required this.userName,
    this.isVerified = false,
    required this.timestamp,
    this.location,
    this.onMenuTap,
    this.onUserTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // User Avatar
        GestureDetector(
          onTap: onUserTap,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.divider,
                width: 0.5,
              ),
            ),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: userAvatar,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.greyLight,
                  child: const Icon(
                    Icons.person,
                    color: AppColors.grey,
                    size: 20,
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.greyLight,
                  child: const Icon(
                    Icons.person,
                    color: AppColors.grey,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
        ),
        
        const SizedBox(width: AppSpacings.sm),
        
        // User Info
        Expanded(
          child: GestureDetector(
            onTap: onUserTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name with verification badge
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        userName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isVerified) ...[
                      const SizedBox(width: 4),
                      Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.check,
                          color: AppColors.white,
                          size: 10,
                        ),
                      ),
                    ],
                  ],
                ),
                
                const SizedBox(height: 2),
                
                // Timestamp and location
                Row(
                  children: [
                    Text(
                      timestamp,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (location != null) ...[
                      const SizedBox(width: 4),
                      const Text(
                        '•',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 12,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(width: 2),
                            Flexible(
                              child: Text(
                                location!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
        
        // Menu Button
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onMenuTap,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Icon(
                Icons.more_horiz,
                color: AppColors.textSecondary,
                size: 20,
                semanticLabel: 'Post options menu',
              ),
            ),
          ),
        ),
      ],
    );
  }
}