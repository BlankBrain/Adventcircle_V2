import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/app_export.dart';
import '../../global_widgets/widgets/navigation/custom_app_bar.dart';
import '../../global_widgets/widgets/navigation/custom_bottom_nav_bar.dart';
import '../../social_feed/views/widgets/organisms/create_post_bar.dart';
import '../../social_feed/views/widgets/molecules/post_card.dart';
import '../controllers/community_controller.dart';
import 'widgets/feed_loading_shimmer.dart';

class FeedView extends GetView<CommunityController> {
  const FeedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Community Feed',
        notificationCount: 0,
        cartCount: 0,
        onNotificationTap: () {
          // TODO: Navigate to notifications
        },
        onCartTap: () {
          // TODO: Navigate to cart
        },
      ),
      body: SafeArea(
        child: Obx(() {
          return RefreshIndicator(
            onRefresh: controller.refreshPosts,
            displacement: 80,
            backgroundColor: AppColors.surface,
            color: AppColors.primary,
            child: Column(
              children: [
                // Create post bar - Fixed at top with loading state
                controller.isLoading.value && controller.posts.isEmpty
                    ? const CreatePostBarLoadingShimmer()
                    : Container(
                        color: AppColors.surface,
                        child: CreatePostBar(
                          userAvatar: 'https://i.pravatar.cc/150?img=1',
                          userName: 'Current User',
                          onTap: () {
                            Get.toNamed('/create-post');
                          },
                        ),
                      ),
                const Divider(height: 1, thickness: 0.5),
                
                // Posts list - Optimized for performance
                Expanded(
                  child: _buildPostsList(),
                ),
              ],
            ),
          );
        }),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 0, // Feed tab
        onTap: (index) {
          // TODO: Handle navigation
        },
      ),
    );
  }

  Widget _buildPostsList() {
    return Obx(() {
      // Error state
      if (controller.errorMessage.value.isNotEmpty && controller.posts.isEmpty) {
        return _buildErrorState();
      }

      // Loading state for initial load
      if (controller.isLoading.value && controller.posts.isEmpty) {
        return _buildLoadingState();
      }

      // Empty state
      if (controller.posts.isEmpty && !controller.isLoading.value) {
        return _buildEmptyState();
      }

      // Posts list with pagination
      return NotificationListener<ScrollNotification>(
        onNotification: (ScrollNotification scrollInfo) {
          // Load more when reaching 80% of scroll
          if (scrollInfo is ScrollUpdateNotification) {
            final double triggerFetchMoreSize = 
                scrollInfo.metrics.maxScrollExtent * 0.8;
            
            if (scrollInfo.metrics.pixels > triggerFetchMoreSize) {
              controller.loadMorePosts();
            }
          }
          return false;
        },
        child: ListView.separated(
          // Performance optimizations
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: EdgeInsets.symmetric(
            vertical: AppSpacings.sm,
            horizontal: AppSpacings.xs,
          ),
          cacheExtent: 1000, // Cache 1000 pixels off-screen
          addRepaintBoundaries: true,
          addSemanticIndexes: true,
          
          // List building
          itemCount: controller.posts.length + (controller.hasMore.value ? 1 : 0),
          separatorBuilder: (context, index) => SizedBox(height: AppSpacings.xs),
          
          itemBuilder: (context, index) {
            // Loading more indicator at the end
            if (index >= controller.posts.length) {
              return _buildLoadingMoreIndicator();
            }

            final post = controller.posts[index];
            
            // Use unique key for better performance and proper widget recycling
            return KeyedSubtree(
              key: ValueKey('post_${post.id}'),
              child: PostCard.fromModel(
                post: post,
                onLike: () => controller.likePost(post.id ?? ''),
                onComment: () => controller.openComments(post.id ?? ''),
                onShare: () => controller.sharePost(post.id ?? ''),
                onMenuTap: () => controller.openPostMenu(post.id ?? ''),
                onCardTap: () {
                  Get.toNamed('/post-detail', arguments: {'postId': post.id});
                },
              ),
            );
          },
        ),
      );
    });
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacings.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[400],
            ),
            SizedBox(height: AppSpacings.md),
            Text(
              'Something went wrong',
              style: Get.textTheme.titleLarge?.copyWith(
                color: Colors.red[700],
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppSpacings.sm),
            Text(
              controller.errorMessage.value,
              style: Get.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacings.lg),
            ElevatedButton.icon(
              onPressed: () => controller.loadPosts(),
              icon: const Icon(Icons.refresh),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacings.lg,
                  vertical: AppSpacings.sm,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return const FeedLoadingShimmer(itemCount: 5);
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacings.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.post_add,
              size: 64,
              color: Colors.grey[400],
            ),
            SizedBox(height: AppSpacings.md),
            Text(
              'No posts yet',
              style: Get.textTheme.titleLarge?.copyWith(
                color: Colors.grey[700],
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppSpacings.sm),
            Text(
              'Be the first to share something with the community!',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacings.lg),
            ElevatedButton.icon(
              onPressed: () => Get.toNamed('/create-post'),
              icon: const Icon(Icons.add),
              label: const Text('Create Post'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacings.lg,
                  vertical: AppSpacings.sm,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingMoreIndicator() {
    return Container(
      padding: EdgeInsets.all(AppSpacings.md),
      alignment: Alignment.center,
      child: controller.isLoadingMore.value
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
                SizedBox(height: AppSpacings.sm),
                Text(
                  'Loading more posts...',
                  style: Get.textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}