import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/app_export.dart';
import '../molecules/post_header.dart';
import '../molecules/post_actions.dart';

/// Donation campaign post card widget for fundraising initiatives
/// 
/// Displays donation campaigns with progress tracking, goal amounts, and call-to-action buttons.
/// Follows AdventCircle's faith-centered design philosophy for charitable giving.
/// 
/// Features:
/// - Campaign header with church/organization info
/// - Campaign image and description
/// - Progress bar showing funds raised
/// - Amount raised vs goal display
/// - Prominent "Donate Now" button
/// - Standard post interactions (like, comment, share)
/// 
/// Example usage:
/// ```dart
/// DonationPostCard(
///   organizationAvatar: 'https://example.com/church-logo.jpg',
///   organizationName: 'Central SDA Church',
///   isVerified: true,
///   timestamp: '2 hours ago',
///   campaignTitle: 'Support to Save Children in Africa',
///   campaignDescription: 'Help us provide clean water and education...',
///   campaignImage: 'https://example.com/campaign.jpg',
///   amountRaised: 2500000,
///   goalAmount: 9000000,
///   donorCount: 342,
///   likeCount: 1200,
///   commentCount: 89,
///   shareCount: 234,
///   isLiked: false,
///   onDonate: () => controller.openDonationPage(campaignId),
///   onLike: () => controller.toggleLike(postId),
///   onComment: () => controller.openComments(postId),
///   onShare: () => controller.sharePost(postId),
/// )
/// ```
class DonationPostCard extends StatelessWidget {
  // Organization/Church properties
  final String organizationAvatar;
  final String organizationName;
  final bool isVerified;
  final String timestamp;
  final String? location;
  final VoidCallback? onMenuTap;
  final VoidCallback? onOrganizationTap;
  
  // Campaign properties
  final String campaignTitle;
  final String campaignDescription;
  final String? campaignImage;
  final double amountRaised;
  final double goalAmount;
  final int donorCount;
  final DateTime? endDate;
  final VoidCallback onDonate;
  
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
  
  const DonationPostCard({
    Key? key,
    required this.organizationAvatar,
    required this.organizationName,
    this.isVerified = false,
    required this.timestamp,
    this.location,
    this.onMenuTap,
    this.onOrganizationTap,
    required this.campaignTitle,
    required this.campaignDescription,
    this.campaignImage,
    required this.amountRaised,
    required this.goalAmount,
    required this.donorCount,
    this.endDate,
    required this.onDonate,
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
  
  double get progressPercentage => (amountRaised / goalAmount).clamp(0.0, 1.0);
  
  String get formattedAmountRaised {
    if (amountRaised >= 1000000) {
      return '\$${(amountRaised / 1000000).toStringAsFixed(1)} million';
    } else if (amountRaised >= 1000) {
      return '\$${(amountRaised / 1000).toStringAsFixed(0)}K';
    }
    return '\$${amountRaised.toStringAsFixed(0)}';
  }
  
  String get formattedGoalAmount {
    if (goalAmount >= 1000000) {
      return '\$${(goalAmount / 1000000).toStringAsFixed(0)} million';
    } else if (goalAmount >= 1000) {
      return '\$${(goalAmount / 1000).toStringAsFixed(0)}K';
    }
    return '\$${goalAmount.toStringAsFixed(0)}';
  }
  
  int get daysRemaining {
    if (endDate == null) return -1;
    return endDate!.difference(DateTime.now()).inDays;
  }
  
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Donation campaign by $organizationName for $campaignTitle',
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
                      userAvatar: organizationAvatar,
                      userName: organizationName,
                      isVerified: isVerified,
                      timestamp: timestamp,
                      location: location,
                      onMenuTap: onMenuTap,
                      onUserTap: onOrganizationTap,
                    ),
                  ),
                  
                  // Campaign Content
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacings.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Campaign Title
                        Text(
                          campaignTitle,
                          style: TextStyle(
                            fontSize: AppTextSizes.large,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: AppSpacings.xs),
                        
                        // Campaign Description
                        Text(
                          campaignDescription,
                          style: TextStyle(
                            fontSize: AppTextSizes.medium,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: AppSpacings.sm),
                      ],
                    ),
                  ),
                  
                  // Campaign Image
                  if (campaignImage != null)
                    Container(
                      width: double.infinity,
                      height: 200,
                      margin: const EdgeInsets.only(bottom: AppSpacings.md),
                      child: CachedNetworkImage(
                        imageUrl: campaignImage!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: AppColors.greyLight,
                          child: const Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.greyLight,
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: AppColors.grey,
                            size: 48,
                          ),
                        ),
                      ),
                    ),
                  
                  // Donation Progress Section
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: AppSpacings.md),
                    padding: const EdgeInsets.all(AppSpacings.sm),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: AppSpacings.borderRadiusSm,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Progress Bar
                        Stack(
                          children: [
                            Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: AppColors.greyLight,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 500),
                              height: 8,
                              width: MediaQuery.of(context).size.width * 
                                     progressPercentage * 0.85, // Account for padding
                              decoration: BoxDecoration(
                                color: AppColors.success,
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: AppSpacings.sm),
                        
                        // Amount Raised Text
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  formattedAmountRaised,
                                  style: TextStyle(
                                    fontSize: AppTextSizes.large,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.success,
                                  ),
                                ),
                                Text(
                                  'of $formattedGoalAmount raised',
                                  style: TextStyle(
                                    fontSize: AppTextSizes.small,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${(progressPercentage * 100).toStringAsFixed(0)}%',
                                  style: TextStyle(
                                    fontSize: AppTextSizes.medium,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                if (daysRemaining >= 0)
                                  Text(
                                    '$daysRemaining days left',
                                    style: TextStyle(
                                      fontSize: AppTextSizes.small,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: AppSpacings.xs),
                        
                        // Donor Count
                        Row(
                          children: [
                            Icon(
                              Icons.people_outline,
                              size: 16,
                              color: AppColors.textSecondary,
                            ),
                            SizedBox(width: AppSpacings.xxs),
                            Text(
                              '$donorCount donors',
                              style: TextStyle(
                                fontSize: AppTextSizes.small,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  // Donate Button
                  Container(
                    margin: const EdgeInsets.all(AppSpacings.md),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onDonate,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.success,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacings.sm,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: AppSpacings.borderRadiusSm,
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        'Donate Now',
                        style: TextStyle(
                          fontSize: AppTextSizes.medium,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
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
                      isPrayerPost: false,
                      onLike: onLike,
                      onComment: onComment,
                      onShare: onShare,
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