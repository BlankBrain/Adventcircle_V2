import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/app_export.dart';
import '../molecules/post_header.dart';
import '../molecules/post_content.dart';
import '../molecules/post_actions.dart';

/// Prayer request post card widget for spiritual support
/// 
/// Displays prayer requests with a faith-centered design, allowing community members
/// to offer prayers and support. Features warm styling and optional anonymity.
/// 
/// Features:
/// - Optional anonymous posting
/// - Prayer request text with warm styling
/// - Praying hands icon with prayer count
/// - "Pray" button for spiritual support
/// - Soft, faith-inspired visual design
/// - Standard post interactions
/// 
/// Example usage:
/// ```dart
/// PrayerPostCard(
///   userAvatar: isAnonymous ? 'assets/images/anonymous_avatar.png' : userAvatar,
///   userName: isAnonymous ? 'Anonymous Member' : userName,
///   isAnonymous: true,
///   timestamp: '1 hour ago',
///   prayerRequest: 'Please pray for my family during this difficult time...',
///   prayerCount: 156,
///   hasPrayed: false,
///   images: ['image1.jpg'], // Optional images
///   likeCount: 45,
///   commentCount: 23,
///   shareCount: 5,
///   isLiked: false,
///   onPray: () => controller.addPrayer(postId),
///   onLike: () => controller.toggleLike(postId),
///   onComment: () => controller.openComments(postId),
///   onShare: () => controller.sharePost(postId),
/// )
/// ```
class PrayerPostCard extends StatelessWidget {
  // User properties
  final String userAvatar;
  final String userName;
  final bool isAnonymous;
  final bool isVerified;
  final String timestamp;
  final String? location;
  final VoidCallback? onMenuTap;
  final VoidCallback? onUserTap;
  
  // Prayer content
  final String prayerRequest;
  final List<String>? images;
  final int prayerCount;
  final bool hasPrayed;
  final VoidCallback onPray;
  
  // Post interaction properties
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isLiked;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  
  // Card properties
  final EdgeInsets? margin;
  final VoidCallback? onCardTap;
  
  const PrayerPostCard({
    Key? key,
    required this.userAvatar,
    required this.userName,
    this.isAnonymous = false,
    this.isVerified = false,
    required this.timestamp,
    this.location,
    this.onMenuTap,
    this.onUserTap,
    required this.prayerRequest,
    this.images,
    required this.prayerCount,
    this.hasPrayed = false,
    required this.onPray,
    required this.likeCount,
    required this.commentCount,
    required this.shareCount,
    this.isLiked = false,
    this.onLike,
    this.onComment,
    this.onShare,
    this.margin,
    this.onCardTap,
  }) : super(key: key);
  
  String get displayName => isAnonymous ? 'Anonymous Member' : userName;
  String get displayAvatar => isAnonymous 
      ? 'https://ui-avatars.com/api/?name=Anonymous&background=18457A&color=fff' 
      : userAvatar;
  
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Prayer request post by $displayName',
      child: Container(
        margin: margin ?? AppSpacings.paddingVerticalXs,
        child: Material(
          color: AppColors.surface,
          borderRadius: AppSpacings.borderRadiusMd,
          elevation: 2,
          shadowColor: AppColors.shadowLight,
          child: InkWell(
            onTap: onCardTap,
            borderRadius: AppSpacings.borderRadiusMd,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: AppSpacings.borderRadiusMd,
                // Subtle gradient for prayer posts
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.surface,
                    AppColors.primary.withOpacity(0.02),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Prayer Request Header with special styling
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.05),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(AppSpacings.radiusMd),
                        topRight: Radius.circular(AppSpacings.radiusMd),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: AppSpacings.md,
                        right: AppSpacings.xs,
                        top: AppSpacings.sm,
                        bottom: AppSpacings.xs,
                      ),
                      child: Column(
                        children: [
                          PostHeader(
                            userAvatar: displayAvatar,
                            userName: displayName,
                            isVerified: !isAnonymous && isVerified,
                            timestamp: timestamp,
                            location: location,
                            onMenuTap: onMenuTap,
                            onUserTap: isAnonymous ? null : onUserTap,
                          ),
                          if (isAnonymous)
                            Padding(
                              padding: const EdgeInsets.only(
                                left: 56, // Align with post header text
                                top: AppSpacings.xxs,
                                bottom: AppSpacings.xs,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.privacy_tip_outlined,
                                    size: 14,
                                    color: AppColors.textSecondary,
                                  ),
                                  SizedBox(width: AppSpacings.xxs),
                                  Text(
                                    'Posted anonymously',
                                    style: TextStyle(
                                      fontSize: AppTextSizes.small,
                                      color: AppColors.textSecondary,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Prayer Request Content
                  Padding(
                    padding: const EdgeInsets.all(AppSpacings.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Prayer Icon and Label
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(AppSpacings.xs),
                              decoration: BoxDecoration(
                                color: AppColors.secondary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(AppSpacings.radiusSm),
                              ),
                              child: Icon(
                                Icons.favorite,
                                size: 16,
                                color: AppColors.secondary,
                              ),
                            ),
                            SizedBox(width: AppSpacings.sm),
                            Text(
                              'Prayer Request',
                              style: TextStyle(
                                fontSize: AppTextSizes.medium,
                                fontWeight: FontWeight.w600,
                                color: AppColors.secondary,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: AppSpacings.sm),
                        
                        // Prayer Request Text
                        Text(
                          prayerRequest,
                          style: TextStyle(
                            fontSize: AppTextSizes.medium,
                            color: AppColors.textPrimary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Images (if any)
                  if (images != null && images!.isNotEmpty)
                    PostContent(
                      images: images,
                    ),
                  
                  // Prayer Support Section
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: AppSpacings.md),
                    padding: const EdgeInsets.all(AppSpacings.sm),
                    decoration: BoxDecoration(
                      color: AppColors.secondary.withOpacity(0.05),
                      borderRadius: AppSpacings.borderRadiusSm,
                      border: Border.all(
                        color: AppColors.secondary.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Prayer Count
                        Row(
                          children: [
                            Text(
                              '🙏',
                              style: TextStyle(fontSize: 20),
                            ),
                            SizedBox(width: AppSpacings.xs),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '$prayerCount prayers',
                                  style: TextStyle(
                                    fontSize: AppTextSizes.medium,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                Text(
                                  'offered by the community',
                                  style: TextStyle(
                                    fontSize: AppTextSizes.small,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        
                        // Pray Button
                        ElevatedButton(
                          onPressed: onPray,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: hasPrayed 
                                ? AppColors.secondary 
                                : AppColors.secondary.withOpacity(0.9),
                            foregroundColor: AppColors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacings.md,
                              vertical: AppSpacings.xs,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: AppSpacings.borderRadiusSm,
                            ),
                            elevation: hasPrayed ? 0 : 2,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '🙏',
                                style: TextStyle(fontSize: 16),
                              ),
                              SizedBox(width: AppSpacings.xs),
                              Text(
                                hasPrayed ? 'Prayed' : 'Pray',
                                style: TextStyle(
                                  fontSize: AppTextSizes.medium,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  SizedBox(height: AppSpacings.md),
                  
                  // Divider
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacings.md),
                    child: Divider(
                      height: 1,
                      thickness: 0.5,
                      color: AppColors.divider,
                    ),
                  ),
                  
                  // Post Actions (modified for prayer post)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacings.xs,
                      vertical: AppSpacings.xxs,
                    ),
                    child: PostActions(
                      likeCount: likeCount,
                      commentCount: commentCount,
                      shareCount: shareCount,
                      isLiked: isLiked,
                      isPrayerPost: true,
                      prayerCount: prayerCount,
                      onLike: onLike,
                      onComment: onComment,
                      onShare: onShare,
                      onPrayer: onPray,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}