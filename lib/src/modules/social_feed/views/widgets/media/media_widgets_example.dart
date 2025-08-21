import 'package:flutter/material.dart';
import 'dart:io';
import '../../../../../core/app_export.dart';
import 'media_exports.dart';

/// Example usage of all media widgets in the AdventCircle app
/// 
/// This file demonstrates how to integrate the media widgets
/// into your social feed or other modules.

class MediaWidgetsExample extends StatefulWidget {
  const MediaWidgetsExample({super.key});

  @override
  State<MediaWidgetsExample> createState() => _MediaWidgetsExampleState();
}

class _MediaWidgetsExampleState extends State<MediaWidgetsExample> {
  // Sample data for demonstration
  final List<String> sampleImageUrls = [
    'https://example.com/image1.jpg',
    'https://example.com/image2.jpg',
    'https://example.com/image3.jpg',
    'https://example.com/image4.jpg',
    'https://example.com/image5.jpg',
  ];

  final String sampleVideoUrl = 'https://example.com/sample-video.mp4';
  final String sampleThumbnailUrl = 'https://example.com/video-thumbnail.jpg';

  List<File> selectedMediaFiles = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Media Widgets Example'),
        backgroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: AppSpacings.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Media Gallery Examples'),
            const SizedBox(height: 16),
            
            // Single Image Gallery
            _buildExampleCard(
              title: 'Single Image',
              child: MediaGallery(
                imageUrls: [sampleImageUrls[0]],
                heroTag: 'single_image',
                onImageTap: (index) {
                  print('Tapped image at index: $index');
                },
              ),
            ),
            
            // Two Images Gallery
            _buildExampleCard(
              title: 'Two Images Side by Side',
              child: MediaGallery(
                imageUrls: sampleImageUrls.take(2).toList(),
                heroTag: 'two_images',
              ),
            ),
            
            // Three Images Gallery
            _buildExampleCard(
              title: 'Three Images (1 Large + 2 Small)',
              child: MediaGallery(
                imageUrls: sampleImageUrls.take(3).toList(),
                heroTag: 'three_images',
              ),
            ),
            
            // Multiple Images Gallery with Overlay
            _buildExampleCard(
              title: 'Multiple Images with +X Overlay',
              child: MediaGallery(
                imageUrls: sampleImageUrls,
                heroTag: 'multiple_images',
                maxHeight: 300,
              ),
            ),
            
            const SizedBox(height: 24),
            _buildSectionTitle('Video Player Example'),
            const SizedBox(height: 16),
            
            // Video Player
            _buildExampleCard(
              title: 'Video with Custom Controls',
              child: VideoPlayerWidget(
                videoUrl: sampleVideoUrl,
                thumbnailUrl: sampleThumbnailUrl,
                aspectRatio: 16 / 9,
                autoPlay: false,
                showControls: true,
                onVideoEnd: () {
                  print('Video playback ended');
                },
                onVideoStart: () {
                  print('Video playback started');
                },
              ),
            ),
            
            const SizedBox(height: 24),
            _buildSectionTitle('Media Picker Examples'),
            const SizedBox(height: 16),
            
            // Media Picker Buttons - Different Styles
            _buildExampleCard(
              title: 'Media Picker Button Styles',
              child: Column(
                children: [
                  // Elevated Style
                  MediaPickerButton(
                    onMediaSelected: _handleMediaSelected,
                    style: MediaPickerStyle.elevated,
                    labelText: 'Upload Photos/Videos',
                    maxFiles: 5,
                  ),
                  const SizedBox(height: 12),
                  
                  // Outlined Style
                  MediaPickerButton(
                    onMediaSelected: _handleMediaSelected,
                    style: MediaPickerStyle.outlined,
                    labelText: 'Select from Gallery',
                    allowedTypes: const [MediaType.image],
                  ),
                  const SizedBox(height: 12),
                  
                  // Text Style
                  MediaPickerButton(
                    onMediaSelected: _handleMediaSelected,
                    style: MediaPickerStyle.text,
                    labelText: 'Add Media',
                  ),
                  const SizedBox(height: 12),
                  
                  // Icon Style
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      MediaPickerButton(
                        onMediaSelected: _handleMediaSelected,
                        style: MediaPickerStyle.icon,
                        allowedTypes: const [MediaType.camera],
                      ),
                      const SizedBox(width: 16),
                      MediaPickerButton(
                        onMediaSelected: _handleMediaSelected,
                        style: MediaPickerStyle.icon,
                        customIcon: const Icon(
                          Icons.video_library,
                          color: AppColors.primary,
                        ),
                        allowedTypes: const [MediaType.video],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Display selected media
            if (selectedMediaFiles.isNotEmpty) ...[
              const SizedBox(height: 24),
              _buildSectionTitle('Selected Media Files'),
              const SizedBox(height: 16),
              _buildExampleCard(
                title: 'Selected Files (${selectedMediaFiles.length})',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: selectedMediaFiles.map((file) {
                    final fileName = file.path.split('/').last;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.attach_file,
                            size: 16,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              fileName,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.textSecondary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
            
            const SizedBox(height: 24),
            _buildSectionTitle('Integration Example'),
            const SizedBox(height: 16),
            
            // Complete Post Card with Media
            _buildExampleCard(
              title: 'Post with Media Gallery',
              child: _buildSamplePostCard(),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildExampleCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildSamplePostCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Post Header
        Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppColors.primary,
              child: const Text(
                'JD',
                style: TextStyle(color: AppColors.white),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'John Doe',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '2 hours ago • Mountain View Church',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.more_vert),
              onPressed: () {},
            ),
          ],
        ),
        
        const SizedBox(height: 12),
        
        // Post Content
        const Text(
          'Blessed Sabbath! Sharing some moments from our church fellowship today. '
          'God is good! 🙏',
          style: TextStyle(fontSize: 14),
        ),
        
        const SizedBox(height: 12),
        
        // Media Gallery
        MediaGallery(
          imageUrls: sampleImageUrls.take(4).toList(),
          heroTag: 'post_sample',
          borderRadius: 8,
        ),
        
        const SizedBox(height: 12),
        
        // Post Actions
        Row(
          children: [
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.favorite_border, size: 20),
              label: const Text('Like'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.comment_outlined, size: 20),
              label: const Text('Comment'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.share_outlined, size: 20),
              label: const Text('Share'),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _handleMediaSelected(List<File> files) {
    setState(() {
      selectedMediaFiles = files;
    });
    
    // Show confirmation
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected ${files.length} file(s)'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}