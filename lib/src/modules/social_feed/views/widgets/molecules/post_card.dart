import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/app_export.dart';
import 'post_header.dart';
import 'post_content.dart';
import 'post_actions.dart';

/// Main post card container widget for social feed
/// 
/// This widget provides the overall structure and styling for a social media post,
/// including white background, rounded corners, shadow/elevation, and proper spacing.
/// 
/// Example usage:
/// ```dart
/// PostCard(
///   userAvatar: 'https://example.com/avatar.jpg',
///   userName: 'John Doe',
///   isVerified: true,
///   timestamp: '12 April at 09:28 PM',
///   location: 'Central SDA Church',
///   content: 'Blessed Sabbath everyone!',
///   images: ['image1.jpg', 'image2.jpg'],
///   likeCount: 120,
///   commentCount: 25,
///   shareCount: 10,
///   isLiked: false,
///   isPrayerPost: false,
///   onLike: () => controller.toggleLike(postId),
///   onComment: () => controller.openComments(postId),
///   onShare: () => controller.sharePost(postId),
///   onMenuTap: () => controller.showPostMenu(postId),
/// )
/// ```
class PostCard extends StatelessWidget {
  // Header properties
  final String userAvatar;
  final String userName;
  final bool isVerified;
  final String timestamp;
  final String? location;
  final VoidCallback? onMenuTap;
  final VoidCallback? onUserTap;
  
  // Content properties
  final String? content;
  final List<String>? images;
  final String? videoUrl;
  final String? videoThumbnail;
  final Map<String, String>? linkPreview; // {title, description, image, url}
  
  // Action properties
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isLiked;
  final bool isPrayerPost;
  final int? prayerCount;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onPrayer;
  
  // Card properties
  final EdgeInsets? margin;
  final VoidCallback? onCardTap;
  
  const PostCard({
    Key? key,
    required this.userAvatar,
    required this.userName,
    this.isVerified = false,
    required this.timestamp,
    this.location,
    this.onMenuTap,
    this.onUserTap,
    this.content,
    this.images,
    this.videoUrl,
    this.videoThumbnail,
    this.linkPreview,
    required this.likeCount,
    required this.commentCount,
    required this.shareCount,
    this.isLiked = false,
    this.isPrayerPost = false,
    this.prayerCount,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onPrayer,
    this.margin,
    this.onCardTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Post by $userName',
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
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Post Header
                  Padding(
                    padding: EdgeInsets.only(
                      left: AppSpacings.md,
                      right: AppSpacings.xs,
                      top: AppSpacings.sm,
                      bottom: AppSpacings.xs,
                    ),
                    child: PostHeader(
                      userAvatar: userAvatar,
                      userName: userName,
                      isVerified: isVerified,
                      timestamp: timestamp,
                      location: location,
                      onMenuTap: onMenuTap,
                      onUserTap: onUserTap,
                    ),
                  ),
                  
                  // Post Content
                  if (content != null || 
                      images != null || 
                      videoUrl != null || 
                      linkPreview != null)
                    PostContent(
                      content: content,
                      images: images,
                      videoUrl: videoUrl,
                      videoThumbnail: videoThumbnail,
                      linkPreview: linkPreview,
                    ),
                  
                  // Divider
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacings.md),
                    child: Divider(
                      height: 1,
                      thickness: 0.5,
                      color: AppColors.divider,
                    ),
                  ),
                  
                  // Post Actions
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
                      isPrayerPost: isPrayerPost,
                      prayerCount: prayerCount,
                      onLike: onLike,
                      onComment: onComment,
                      onShare: onShare,
                      onPrayer: onPrayer,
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