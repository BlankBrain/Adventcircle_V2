import 'package:get/get.dart';
import '../../../models/remote_response/post_model.dart';
import '../../../models/remote_response/user_model.dart';
import '../../../core/enums/post_type.dart';
import '../../../core/utils/date_formatter.dart';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:share_plus/share_plus.dart';

class CommunityController extends GetxController {
  final posts = <PostModel>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final isRefreshing = false.obs;
  final selectedPostType = 'all'.obs;
  final hasMore = true.obs;
  final errorMessage = ''.obs;
  
  final _pageSize = 10;
  int _currentPage = 0;
  
  @override
  void onInit() {
    super.onInit();
    loadPosts();
  }
  
  Future<void> loadPosts() async {
    try {
      if (isLoading.value || isLoadingMore.value) return;
      
      isLoading.value = posts.isEmpty;
      isLoadingMore.value = posts.isNotEmpty;
      errorMessage.value = '';
      
      // Simulate API delay
      await Future.delayed(const Duration(milliseconds: 800));
      
      // Generate mock data with realistic content
      final newPosts = _generateMockPosts(_pageSize, _currentPage);
      
      if (_currentPage == 0) {
        posts.value = newPosts;
      } else {
        posts.addAll(newPosts);
      }
      
      _currentPage++;
      hasMore.value = newPosts.length == _pageSize;
      
    } catch (e) {
      errorMessage.value = 'Failed to load posts. Please try again.';
      if (kDebugMode) {
        print('Error loading posts: $e');
      }
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }
  
  Future<void> refreshPosts() async {
    if (isRefreshing.value) return;
    
    try {
      isRefreshing.value = true;
      _currentPage = 0;
      hasMore.value = true;
      
      await Future.delayed(const Duration(milliseconds: 500));
      
      final newPosts = _generateMockPosts(_pageSize, 0);
      posts.value = newPosts;
      _currentPage = 1;
      
      Get.snackbar(
        'Success',
        'Feed refreshed',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 1),
      );
      
    } catch (e) {
      errorMessage.value = 'Failed to refresh posts';
    } finally {
      isRefreshing.value = false;
    }
  }
  
  Future<void> loadMorePosts() async {
    if (hasMore.value && !isLoadingMore.value) {
      await loadPosts();
    }
  }
  
  void filterPostsByType(String type) {
    selectedPostType.value = type;
    // Reset pagination and reload with filter
    _currentPage = 0;
    loadPosts();
  }
  
  void likePost(String postId) {
    final postIndex = posts.indexWhere((post) => post.id == postId);
    if (postIndex != -1) {
      final post = posts[postIndex];
      final updatedPost = post.copyWith(
        isLiked: !post.isLiked,
        likesCount: post.isLiked ? post.likesCount - 1 : post.likesCount + 1,
      );
      posts[postIndex] = updatedPost;
      
      // Animate like action
      Get.snackbar(
        post.isLiked ? 'Unliked' : 'Liked',
        post.isLiked ? 'Post removed from favorites' : 'Post added to favorites',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(milliseconds: 800),
      );
    }
  }
  
  Future<void> sharePost(String postId) async {
    try {
      final post = posts.firstWhere((p) => p.id == postId);
      final shareText = '${post.content}\n\nShared from AdventCircle';
      
      await Share.share(
        shareText,
        subject: 'Check out this post from AdventCircle',
      );
      
      // Update share count
      final postIndex = posts.indexWhere((post) => post.id == postId);
      if (postIndex != -1) {
        final updatedPost = posts[postIndex].copyWith(
          sharesCount: posts[postIndex].sharesCount + 1,
        );
        posts[postIndex] = updatedPost;
      }
      
    } catch (e) {
      Get.snackbar('Error', 'Failed to share post');
    }
  }
  
  void openComments(String postId) {
    // Navigate to post detail with comments
    Get.toNamed('/post-detail', arguments: {'postId': postId});
  }
  
  void openPostMenu(String postId) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.bookmark_border),
              title: const Text('Save Post'),
              onTap: () {
                Get.back();
                Get.snackbar('Saved', 'Post saved to your bookmarks');
              },
            ),
            ListTile(
              leading: const Icon(Icons.report_outlined),
              title: const Text('Report Post'),
              onTap: () {
                Get.back();
                Get.snackbar('Reported', 'Post has been reported');
              },
            ),
            ListTile(
              leading: const Icon(Icons.block),
              title: const Text('Hide Post'),
              onTap: () {
                Get.back();
                final postIndex = posts.indexWhere((p) => p.id == postId);
                if (postIndex != -1) {
                  posts.removeAt(postIndex);
                }
                Get.snackbar('Hidden', 'Post hidden from your feed');
              },
            ),
          ],
        ),
      ),
    );
  }
  
  List<PostModel> _generateMockPosts(int count, int page) {
    final random = Random();
    final users = _getMockUsers();
    final posts = <PostModel>[];
    
    final postContents = [
      'Blessed Sabbath everyone! May your day be filled with peace and spiritual reflection.',
      'Join us this evening for our midweek prayer service. All are welcome!',
      'Thank you to everyone who participated in our community outreach program last weekend.',
      'Reminder: Youth group meets this Friday at 7 PM. Bring a friend!',
      'Beautiful sunrise this morning reminded me of God\'s daily blessings.',
      'Our church choir is looking for new members. No experience required, just a joyful heart!',
      'Potluck dinner this Sunday after service. Please bring a dish to share.',
      'Bible study continues tonight with Chapter 5. See you there!',
      'Grateful for our church family and all the love and support we share.',
      'Volunteering at the local food bank tomorrow. Who wants to join?',
      'Sunday school for children starts at 9:30 AM. All ages welcome!',
      'Prayers needed for our community members facing difficult times.',
      'Exciting news! Our church is planning a community garden project.',
      'Join our worship team! We need musicians and singers.',
      'Thank you for your generous donations to our building fund.',
      'Fellowship breakfast this Saturday at 8 AM in the church hall.',
      'Our pastor\'s new sermon series starts this Sunday. Don\'t miss it!',
      'Youth mission trip fundraiser happening next month. Stay tuned!',
      'Celebrating 25 years of our children\'s ministry program!',
      'Special guest speaker joining us next Sunday for morning worship.',
    ];
    
    final imageUrls = [
      'https://picsum.photos/400/300?random=1',
      'https://picsum.photos/400/300?random=2',
      'https://picsum.photos/400/300?random=3',
      'https://picsum.photos/400/300?random=4',
      'https://picsum.photos/400/300?random=5',
    ];
    
    for (int i = 0; i < count; i++) {
      final user = users[random.nextInt(users.length)];
      final content = postContents[random.nextInt(postContents.length)];
      final hasImages = random.nextBool() && random.nextBool();
      final imageCount = hasImages ? random.nextInt(3) + 1 : 0;
      final images = imageCount > 0 
          ? List.generate(imageCount, (index) => imageUrls[random.nextInt(imageUrls.length)])
          : <String>[];
      
      final createdAt = DateTime.now().subtract(
        Duration(
          hours: random.nextInt(48),
          minutes: random.nextInt(60),
        ),
      );
      
      posts.add(
        PostModel(
          id: 'post_${page}_$i',
          content: content,
          type: PostType.text,
          userId: user.id,
          user: user,
          images: images,
          likesCount: random.nextInt(50) + 5,
          commentsCount: random.nextInt(15) + 2,
          sharesCount: random.nextInt(10),
          isLiked: random.nextBool() && random.nextBool(),
          createdAt: createdAt,
          updatedAt: createdAt,
        ),
      );
    }
    
    return posts;
  }
  
  List<UserModel> _getMockUsers() {
    return [
      UserModel(
        id: 'user_1',
        firstName: 'Sarah',
        lastName: 'Johnson',
        email: 'sarah.johnson@email.com',
        profileImageUrl: 'https://i.pravatar.cc/150?img=1',
        isVerified: true,
      ),
      UserModel(
        id: 'user_2',
        firstName: 'Michael',
        lastName: 'Brown',
        email: 'michael.brown@email.com',
        profileImageUrl: 'https://i.pravatar.cc/150?img=2',
        isVerified: false,
      ),
      UserModel(
        id: 'user_3',
        firstName: 'Emily',
        lastName: 'Davis',
        email: 'emily.davis@email.com',
        profileImageUrl: 'https://i.pravatar.cc/150?img=3',
        isVerified: true,
      ),
      UserModel(
        id: 'user_4',
        firstName: 'Pastor',
        lastName: 'Williams',
        email: 'pastor.williams@church.com',
        profileImageUrl: 'https://i.pravatar.cc/150?img=4',
        isVerified: true,
      ),
      UserModel(
        id: 'user_5',
        firstName: 'Jennifer',
        lastName: 'Miller',
        email: 'jennifer.miller@email.com',
        profileImageUrl: 'https://i.pravatar.cc/150?img=5',
        isVerified: false,
      ),
      UserModel(
        id: 'user_6',
        firstName: 'David',
        lastName: 'Wilson',
        email: 'david.wilson@email.com',
        profileImageUrl: 'https://i.pravatar.cc/150?img=6',
        isVerified: true,
      ),
    ];
  }
}