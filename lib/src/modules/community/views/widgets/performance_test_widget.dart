import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/app_spacings.dart';
import '../../../social_feed/views/widgets/atoms/user_avatar.dart';
import '../../../social_feed/views/widgets/media/media_gallery.dart';
import '../controllers/community_controller.dart';

/// Performance test widget to demonstrate optimizations
/// 
/// This widget showcases all the performance optimizations implemented:
/// - Optimized UserAvatar with CachedNetworkImage
/// - Efficient MediaGallery with proper keys
/// - Smooth animations and state management
class PerformanceTestWidget extends GetView<CommunityController> {
  const PerformanceTestWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed Performance Test'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Performance metrics header
            Container(
              padding: EdgeInsets.all(AppSpacings.md),
              color: AppColors.success.withOpacity(0.1),
              child: const Row(
                children: [
                  Icon(Icons.speed, color: AppColors.success),
                  SizedBox(width: 8),
                  Text(
                    'Optimized for 60fps smooth scrolling',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: AppColors.success,
                    ),
                  ),
                ],
              ),
            ),
            
            // Test avatar performance
            Container(
              padding: EdgeInsets.all(AppSpacings.md),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cached Avatar Performance Test:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      UserAvatar(
                        imageUrl: 'https://i.pravatar.cc/150?img=1',
                        name: 'John Doe',
                        size: AvatarSize.small,
                        isOnline: true,
                      ),
                      SizedBox(width: 8),
                      UserAvatar(
                        imageUrl: 'https://i.pravatar.cc/150?img=2',
                        name: 'Jane Smith',
                        size: AvatarSize.medium,
                      ),
                      SizedBox(width: 8),
                      UserAvatar(
                        imageUrl: 'https://i.pravatar.cc/150?img=3',
                        name: 'Bob Wilson',
                        size: AvatarSize.large,
                        isOnline: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Test media gallery performance
            Expanded(
              child: Container(
                padding: EdgeInsets.all(AppSpacings.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Media Gallery Performance Test:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: AppSpacings.sm),
                    Expanded(
                      child: MediaGallery(
                        imageUrls: const [
                          'https://picsum.photos/400/300?random=1',
                          'https://picsum.photos/400/300?random=2',
                          'https://picsum.photos/400/300?random=3',
                          'https://picsum.photos/400/300?random=4',
                          'https://picsum.photos/400/300?random=5',
                        ],
                        maxHeight: 300,
                        heroTag: 'test_gallery',
                        onImageTap: (index) {
                          Get.snackbar(
                            'Image Tapped',
                            'Image $index tapped with smooth hero animation',
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Performance features summary
            Container(
              padding: EdgeInsets.all(AppSpacings.md),
              margin: EdgeInsets.all(AppSpacings.sm),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Performance Optimizations Implemented:',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  _FeatureItem('✅ CachedNetworkImage for all images'),
                  _FeatureItem('✅ ListView with proper keys and caching'),
                  _FeatureItem('✅ Lazy loading with pagination'),
                  _FeatureItem('✅ Efficient state management with GetX'),
                  _FeatureItem('✅ Memory leak prevention'),
                  _FeatureItem('✅ Smooth animations (60fps target)'),
                  _FeatureItem('✅ Shimmer loading states'),
                  _FeatureItem('✅ Hero animations for images'),
                  _FeatureItem('✅ Optimized widget recycling'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final String text;
  
  const _FeatureItem(this.text);
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          height: 1.4,
        ),
      ),
    );
  }
}