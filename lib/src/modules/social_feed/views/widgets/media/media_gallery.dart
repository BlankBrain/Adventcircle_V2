import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/app_export.dart';
import 'image_viewer.dart';

/// MediaGallery - A responsive multi-image grid view widget
/// 
/// Features:
/// - Dynamic layout based on image count
/// - Single image: full width display
/// - 2 images: side by side layout
/// - 3 images: 1 large + 2 small layout
/// - 4+ images: 2x2 grid with "+X" overlay on 4th image
/// - Tap to view full screen
/// - Smooth loading with placeholders
/// - Accessibility support
/// 
/// Example usage:
/// ```dart
/// MediaGallery(
///   imageUrls: post.imageUrls,
///   heroTag: 'post_${post.id}',
///   onImageTap: (index) => print('Image $index tapped'),
/// )
/// ```
class MediaGallery extends StatelessWidget {
  /// List of image URLs to display
  final List<String> imageUrls;
  
  /// Maximum height for the gallery
  final double maxHeight;
  
  /// Spacing between images
  final double spacing;
  
  /// Border radius for images
  final double borderRadius;
  
  /// Hero animation tag prefix
  final String? heroTag;
  
  /// Callback when an image is tapped
  final Function(int index)? onImageTap;
  
  /// Whether to enable full screen viewing
  final bool enableFullScreen;
  
  /// Placeholder widget while loading
  final Widget? placeholder;
  
  /// Error widget for failed image loads
  final Widget? errorWidget;

  const MediaGallery({
    super.key,
    required this.imageUrls,
    this.maxHeight = 400,
    this.spacing = 2,
    this.borderRadius = 12,
    this.heroTag,
    this.onImageTap,
    this.enableFullScreen = true,
    this.placeholder,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrls.isEmpty) {
      return const SizedBox.shrink();
    }

    return Semantics(
      label: 'Gallery with ${imageUrls.length} ${imageUrls.length == 1 ? 'image' : 'images'}',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: _buildGalleryLayout(context),
      ),
    );
  }

  /// Builds the appropriate layout based on image count
  Widget _buildGalleryLayout(BuildContext context) {
    switch (imageUrls.length) {
      case 1:
        return _buildSingleImage(context);
      case 2:
        return _buildTwoImages(context);
      case 3:
        return _buildThreeImages(context);
      default:
        return _buildGridImages(context);
    }
  }

  /// Single image layout - full width
  Widget _buildSingleImage(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: maxHeight,
      child: _buildImageTile(
        context: context,
        imageUrl: imageUrls[0],
        index: 0,
        fit: BoxFit.cover,
      ),
    );
  }

  /// Two images layout - side by side
  Widget _buildTwoImages(BuildContext context) {
    return SizedBox(
      height: maxHeight * 0.75,
      child: Row(
        children: [
          Expanded(
            child: _buildImageTile(
              context: context,
              imageUrl: imageUrls[0],
              index: 0,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: spacing),
          Expanded(
            child: _buildImageTile(
              context: context,
              imageUrl: imageUrls[1],
              index: 1,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  /// Three images layout - 1 large + 2 small
  Widget _buildThreeImages(BuildContext context) {
    return SizedBox(
      height: maxHeight,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: _buildImageTile(
              context: context,
              imageUrl: imageUrls[0],
              index: 0,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: spacing),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: _buildImageTile(
                    context: context,
                    imageUrl: imageUrls[1],
                    index: 1,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: spacing),
                Expanded(
                  child: _buildImageTile(
                    context: context,
                    imageUrl: imageUrls[2],
                    index: 2,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Four or more images layout - 2x2 grid with overlay
  Widget _buildGridImages(BuildContext context) {
    return SizedBox(
      height: maxHeight,
      child: Column(
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _buildImageTile(
                    context: context,
                    imageUrl: imageUrls[0],
                    index: 0,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: spacing),
                Expanded(
                  child: _buildImageTile(
                    context: context,
                    imageUrl: imageUrls[1],
                    index: 1,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: spacing),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _buildImageTile(
                    context: context,
                    imageUrl: imageUrls[2],
                    index: 2,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: spacing),
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      _buildImageTile(
                        context: context,
                        imageUrl: imageUrls[3],
                        index: 3,
                        fit: BoxFit.cover,
                      ),
                      if (imageUrls.length > 4)
                        _buildMoreOverlay(context, imageUrls.length - 4),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the "+X" overlay for additional images
  Widget _buildMoreOverlay(BuildContext context, int count) {
    return Positioned.fill(
      child: GestureDetector(
        onTap: () => _handleImageTap(context, 3),
        child: Container(
          color: Colors.black.withOpacity(0.6),
          child: Center(
            child: Text(
              '+$count',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Builds an individual image tile
  Widget _buildImageTile({
    required BuildContext context,
    required String imageUrl,
    required int index,
    required BoxFit fit,
  }) {
    final String imageHeroTag = heroTag != null ? '${heroTag}_$index' : 'image_$index';
    
    return Semantics(
      label: 'Image ${index + 1} of ${imageUrls.length}',
      button: true,
      child: GestureDetector(
        onTap: () => _handleImageTap(context, index),
        child: Hero(
          tag: imageHeroTag,
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: fit,
            placeholder: (context, url) => placeholder ?? _buildDefaultPlaceholder(),
            errorWidget: (context, url, error) => 
                errorWidget ?? _buildDefaultErrorWidget(),
            fadeInDuration: const Duration(milliseconds: 300),
            fadeOutDuration: const Duration(milliseconds: 300),
          ),
        ),
      ),
    );
  }

  /// Default placeholder widget
  Widget _buildDefaultPlaceholder() {
    return Shimmer.fromColors(
      baseColor: AppColors.greyLight,
      highlightColor: AppColors.white,
      child: Container(
        color: AppColors.greyLight,
      ),
    );
  }

  /// Default error widget
  Widget _buildDefaultErrorWidget() {
    return Container(
      color: AppColors.greyLight,
      child: const Center(
        child: Icon(
          Icons.broken_image,
          color: AppColors.grey,
          size: 48,
        ),
      ),
    );
  }

  /// Handles image tap events
  void _handleImageTap(BuildContext context, int index) {
    onImageTap?.call(index);
    
    if (enableFullScreen) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ImageViewer(
            imageUrls: imageUrls,
            initialIndex: index,
            heroTag: heroTag,
          ),
        ),
      );
    }
  }
}