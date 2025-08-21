import 'package:flutter/material.dart';
import 'atoms_export.dart';
import '../../../../../core/app_export.dart';

/// Sample usage of atomic widgets for the AdventCircle social feed
/// 
/// This file demonstrates how to use the atomic components in real scenarios.
/// These examples can be used as references for implementing the social feed UI.

class AtomicWidgetsSample extends StatelessWidget {
  const AtomicWidgetsSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Social Feed Atomic Widgets'),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: AppSpacings.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('User Avatars'),
            _buildAvatarSection(),
            const SizedBox(height: AppSpacings.xl),
            
            _buildSectionTitle('Action Buttons'),
            _buildActionButtonSection(),
            const SizedBox(height: AppSpacings.xl),
            
            _buildSectionTitle('Timestamps'),
            _buildTimestampSection(),
            const SizedBox(height: AppSpacings.xl),
            
            _buildSectionTitle('Media Thumbnails'),
            _buildMediaThumbnailSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacings.md),
      child: Text(
        title,
        style: AppTextSizes.headlineMedium.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildAvatarSection() {
    return Wrap(
      spacing: AppSpacings.md,
      runSpacing: AppSpacings.md,
      children: [
        // Small avatar
        const UserAvatar(
          name: 'John Doe',
          size: AvatarSize.small,
          imageUrl: 'https://i.pravatar.cc/150?img=1',
        ),
        
        // Medium avatar with online status
        const UserAvatar(
          name: 'Sarah Smith',
          size: AvatarSize.medium,
          imageUrl: 'https://i.pravatar.cc/150?img=2',
          isOnline: true,
        ),
        
        // Large avatar with initials fallback
        const UserAvatar(
          name: 'David Johnson',
          size: AvatarSize.large,
          borderColor: AppColors.secondary,
        ),
        
        // Loading avatar
        const UserAvatar(
          name: 'Loading User',
          size: AvatarSize.medium,
          isLoading: true,
        ),
      ],
    );
  }

  Widget _buildActionButtonSection() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Like button
            ActionButton(
              icon: Icons.favorite_outline,
              activeIcon: Icons.favorite,
              label: 'Like',
              count: 42,
              isActive: true,
              activeIconColor: AppColors.error,
              onPressed: () {},
            ),
            
            // Comment button
            ActionButton(
              icon: Icons.comment_outlined,
              label: 'Comment',
              count: 12,
              onPressed: () {},
            ),
            
            // Share button
            ActionButton(
              icon: Icons.share_outlined,
              label: 'Share',
              count: 5,
              onPressed: () {},
            ),
          ],
        ),
        const SizedBox(height: AppSpacings.md),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Prayer button (AdventCircle specific)
            ActionButton(
              icon: Icons.favorite_outline,
              activeIcon: Icons.favorite,
              label: 'Pray',
              count: 18,
              activeIconColor: AppColors.secondary,
              onPressed: () {},
            ),
            
            // Bookmark button
            ActionButton(
              icon: Icons.bookmark_outline,
              activeIcon: Icons.bookmark,
              isActive: true,
              activeIconColor: AppColors.primary,
              onPressed: () {},
            ),
            
            // Loading button
            const ActionButton(
              icon: Icons.refresh,
              label: 'Loading',
              isLoading: true,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimestampSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Recent timestamp
        TimestampWidget(
          dateTime: DateTime.now().subtract(const Duration(minutes: 5)),
          prefix: 'Posted',
        ),
        const SizedBox(height: AppSpacings.sm),
        
        // Yesterday timestamp
        TimestampWidget(
          dateTime: DateTime.now().subtract(const Duration(days: 1)),
          showIcon: true,
        ),
        const SizedBox(height: AppSpacings.sm),
        
        // Older timestamp with custom style
        TimestampWidget(
          dateTime: DateTime.now().subtract(const Duration(days: 30)),
          prefix: 'Updated',
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: AppTextSizes.sizeXs,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildMediaThumbnailSection() {
    return Column(
      children: [
        // Grid of media thumbnails
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          mainAxisSpacing: AppSpacings.xs,
          crossAxisSpacing: AppSpacings.xs,
          children: [
            // Image thumbnail
            MediaThumbnail(
              imageUrl: 'https://picsum.photos/200/200?random=1',
              mediaType: MediaType.image,
              onTap: () {},
            ),
            
            // Video thumbnail
            MediaThumbnail(
              imageUrl: 'https://picsum.photos/200/200?random=2',
              mediaType: MediaType.video,
              videoDuration: const Duration(minutes: 2, seconds: 30),
              onTap: () {},
            ),
            
            // Multiple images indicator
            MediaThumbnail(
              imageUrl: 'https://picsum.photos/200/200?random=3',
              remainingCount: 5,
              onTap: () {},
            ),
            
            // Loading thumbnail
            const MediaThumbnail(
              mediaType: MediaType.image,
              showLoadingIndicator: true,
            ),
            
            // Error state
            const MediaThumbnail(
              imageUrl: 'invalid_url',
              mediaType: MediaType.image,
            ),
            
            // Blurred thumbnail (sensitive content)
            MediaThumbnail(
              imageUrl: 'https://picsum.photos/200/200?random=4',
              blurred: true,
              onTap: () {},
            ),
          ],
        ),
        
        const SizedBox(height: AppSpacings.md),
        
        // Large media thumbnail with custom overlay
        MediaThumbnail(
          imageUrl: 'https://picsum.photos/400/300?random=5',
          width: double.infinity,
          height: 200,
          borderRadius: AppSpacings.radiusLg,
          customOverlay: Positioned(
            bottom: AppSpacings.md,
            left: AppSpacings.md,
            right: AppSpacings.md,
            child: Container(
              padding: AppSpacings.paddingSm,
              decoration: BoxDecoration(
                color: AppColors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(AppSpacings.radiusSm),
              ),
              child: const Text(
                'Church Fellowship Event - Join us this Sabbath!',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: AppTextSizes.sizeSm,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          onTap: () {},
        ),
      ],
    );
  }
}