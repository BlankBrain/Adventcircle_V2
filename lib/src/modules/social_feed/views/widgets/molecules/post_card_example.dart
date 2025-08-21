import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/app_export.dart';
import 'post_card.dart';

/// Example usage of PostCard widget
/// 
/// This demonstrates how to integrate the PostCard widget
/// in a social feed with GetX controller
class PostCardExample extends StatelessWidget {
  const PostCardExample({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Social Feed'),
        backgroundColor: AppColors.primary,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: AppSpacings.xs),
        children: [
          // Example 1: Text-only post
          PostCard(
            userAvatar: 'https://i.pravatar.cc/150?img=1',
            userName: 'Elder John Smith',
            isVerified: true,
            timestamp: '2 hours ago',
            location: 'Central SDA Church',
            content: 'Blessed Sabbath everyone! May the Lord bless your worship today. '
                'Remember to keep the Sabbath day holy and spend time in fellowship '
                'with our church family. See you all at the evening service!',
            likeCount: 245,
            commentCount: 32,
            shareCount: 12,
            isLiked: false,
            onLike: () => print('Like toggled'),
            onComment: () => print('Open comments'),
            onShare: () => print('Share post'),
            onMenuTap: () => print('Show menu'),
            onUserTap: () => print('Navigate to profile'),
          ),
          
          // Example 2: Post with single image
          PostCard(
            userAvatar: 'https://i.pravatar.cc/150?img=2',
            userName: 'Youth Ministry',
            isVerified: true,
            timestamp: '5 hours ago',
            content: 'Amazing turnout at today\'s youth rally! God is moving in powerful ways among our young people.',
            images: const [
              'https://picsum.photos/800/450?random=1',
            ],
            likeCount: 523,
            commentCount: 67,
            shareCount: 45,
            isLiked: true,
            onLike: () => print('Like toggled'),
            onComment: () => print('Open comments'),
            onShare: () => print('Share post'),
          ),
          
          // Example 3: Post with multiple images
          PostCard(
            userAvatar: 'https://i.pravatar.cc/150?img=3',
            userName: 'Sister Mary Johnson',
            timestamp: '1 day ago',
            location: 'Mission Trip - Kenya',
            content: 'God\'s work continues here in Kenya! These children have stolen our hearts.',
            images: const [
              'https://picsum.photos/400/300?random=2',
              'https://picsum.photos/400/300?random=3',
              'https://picsum.photos/400/300?random=4',
              'https://picsum.photos/400/300?random=5',
            ],
            likeCount: 1234,
            commentCount: 156,
            shareCount: 89,
            isLiked: false,
            onLike: () => print('Like toggled'),
            onComment: () => print('Open comments'),
            onShare: () => print('Share post'),
          ),
          
          // Example 4: Prayer request post
          PostCard(
            userAvatar: 'https://i.pravatar.cc/150?img=4',
            userName: 'Brother David Lee',
            timestamp: '3 hours ago',
            content: 'Please pray for my mother who is going through surgery tomorrow. '
                'We trust in God\'s healing power and appreciate your prayers.',
            likeCount: 89,
            commentCount: 45,
            shareCount: 5,
            isLiked: false,
            isPrayerPost: true,
            prayerCount: 67,
            onLike: () => print('Like toggled'),
            onComment: () => print('Open comments'),
            onShare: () => print('Share post'),
            onPrayer: () => print('Added prayer'),
          ),
          
          // Example 5: Post with link preview
          PostCard(
            userAvatar: 'https://i.pravatar.cc/150?img=5',
            userName: 'AdventCircle News',
            isVerified: true,
            timestamp: '6 hours ago',
            content: 'New article: Understanding the 28 Fundamental Beliefs',
            linkPreview: const {
              'title': '28 Fundamental Beliefs of the SDA Church',
              'description': 'A comprehensive guide to understanding the core beliefs that unite Seventh-day Adventists worldwide.',
              'image': 'https://picsum.photos/800/400?random=6',
              'url': 'adventcircle.com/beliefs',
            },
            likeCount: 342,
            commentCount: 28,
            shareCount: 156,
            isLiked: false,
            onLike: () => print('Like toggled'),
            onComment: () => print('Open comments'),
            onShare: () => print('Share post'),
          ),
          
          // Example 6: Video post
          PostCard(
            userAvatar: 'https://i.pravatar.cc/150?img=6',
            userName: 'Pastor Michael Brown',
            isVerified: true,
            timestamp: '1 week ago',
            location: 'General Conference',
            content: 'Powerful message from this week\'s sermon on faith and perseverance.',
            videoUrl: 'https://example.com/video.mp4',
            videoThumbnail: 'https://picsum.photos/800/450?random=7',
            likeCount: 2456,
            commentCount: 234,
            shareCount: 567,
            isLiked: true,
            onLike: () => print('Like toggled'),
            onComment: () => print('Open comments'),
            onShare: () => print('Share post'),
          ),
        ],
      ),
    );
  }
}

/// Example with GetX Controller Integration
class SocialFeedController extends GetxController {
  final posts = <PostModel>[].obs;
  final isLoading = false.obs;
  
  void toggleLike(String postId) {
    final index = posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      posts[index] = posts[index].copyWith(
        isLiked: !posts[index].isLiked,
        likeCount: posts[index].isLiked 
            ? posts[index].likeCount - 1 
            : posts[index].likeCount + 1,
      );
    }
  }
  
  void openComments(String postId) {
    Get.toNamed('/comments', arguments: {'postId': postId});
  }
  
  void sharePost(String postId) {
    // Implement share functionality
    Get.snackbar(
      'Share',
      'Sharing post...',
      backgroundColor: AppColors.primary,
      colorText: AppColors.white,
    );
  }
  
  void showPostMenu(String postId) {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.bookmark_outline),
              title: const Text('Save Post'),
              onTap: () {
                Get.back();
                // Save post logic
              },
            ),
            ListTile(
              leading: const Icon(Icons.report_outlined),
              title: const Text('Report Post'),
              onTap: () {
                Get.back();
                // Report post logic
              },
            ),
            ListTile(
              leading: const Icon(Icons.block),
              title: const Text('Block User'),
              onTap: () {
                Get.back();
                // Block user logic
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void addPrayer(String postId) {
    // Add prayer logic
    Get.snackbar(
      'Prayer Added',
      'Your prayer has been added',
      backgroundColor: AppColors.secondary,
      colorText: AppColors.white,
    );
  }
}

// Example PostModel for demonstration
class PostModel {
  final String id;
  final String userAvatar;
  final String userName;
  final bool isVerified;
  final String timestamp;
  final String? location;
  final String? content;
  final List<String>? images;
  final String? videoUrl;
  final String? videoThumbnail;
  final Map<String, String>? linkPreview;
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isLiked;
  final bool isPrayerPost;
  final int? prayerCount;
  
  PostModel({
    required this.id,
    required this.userAvatar,
    required this.userName,
    this.isVerified = false,
    required this.timestamp,
    this.location,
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
  });
  
  PostModel copyWith({
    String? id,
    String? userAvatar,
    String? userName,
    bool? isVerified,
    String? timestamp,
    String? location,
    String? content,
    List<String>? images,
    String? videoUrl,
    String? videoThumbnail,
    Map<String, String>? linkPreview,
    int? likeCount,
    int? commentCount,
    int? shareCount,
    bool? isLiked,
    bool? isPrayerPost,
    int? prayerCount,
  }) {
    return PostModel(
      id: id ?? this.id,
      userAvatar: userAvatar ?? this.userAvatar,
      userName: userName ?? this.userName,
      isVerified: isVerified ?? this.isVerified,
      timestamp: timestamp ?? this.timestamp,
      location: location ?? this.location,
      content: content ?? this.content,
      images: images ?? this.images,
      videoUrl: videoUrl ?? this.videoUrl,
      videoThumbnail: videoThumbnail ?? this.videoThumbnail,
      linkPreview: linkPreview ?? this.linkPreview,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      shareCount: shareCount ?? this.shareCount,
      isLiked: isLiked ?? this.isLiked,
      isPrayerPost: isPrayerPost ?? this.isPrayerPost,
      prayerCount: prayerCount ?? this.prayerCount,
    );
  }
}