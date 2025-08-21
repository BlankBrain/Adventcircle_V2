import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/colors.dart';
import '../../global_widgets/widgets/navigation/custom_app_bar.dart';
import '../../global_widgets/widgets/navigation/custom_bottom_nav_bar.dart';
import '../../social_feed/views/widgets/organisms/create_post_bar.dart';
import '../../social_feed/views/widgets/molecules/post_card.dart';
import '../controllers/community_controller.dart';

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
      body: RefreshIndicator(
        onRefresh: controller.refreshPosts,
        child: Column(
          children: [
            // Create post bar
            CreatePostBar(
              userAvatar: 'https://via.placeholder.com/150',
              userName: 'Current User',
              onTap: () {
                Get.toNamed('/create-post');
              },
            ),
            const Divider(height: 1),
            // Posts list
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value && controller.posts.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                
                if (controller.posts.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.post_add,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No posts yet',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Be the first to share something!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  );
                }
                
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: controller.posts.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final post = controller.posts[index];
                    return PostCard(
                      userName: 'User Name',
                      userAvatar: 'https://via.placeholder.com/150',
                      timestamp: '2 hours ago',
                      content: post.content ?? '',
                      images: post.images ?? [],
                      likeCount: 0,
                      commentCount: 0,
                      shareCount: 0,
                      isLiked: false,
                      onLike: () => controller.likePost(post.id ?? ''),
                      onComment: () {
                        // TODO: Navigate to comments
                      },
                      onShare: () => controller.sharePost(post.id ?? ''),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: 0, // Feed tab
        onTap: (index) {
          // TODO: Handle navigation
        },
      ),
    );
  }
}