import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../../core/app_export.dart';

/// MediaThumbnail - A versatile media preview widget for images and videos
/// 
/// Features:
/// - Lazy loading with shimmer placeholder
/// - Video indicator overlay for video content
/// - Multiple image count overlay ("+3" style)
/// - Error state handling with fallback
/// - Rounded corners with customizable radius
/// - Accessibility support
/// 
/// Example usage:
/// ```dart
/// MediaThumbnail(
///   imageUrl: media.thumbnailUrl,
///   isVideo: media.type == MediaType.video,
///   remainingCount: gallery.length - 1,
///   onTap: () => openMediaViewer(media),
/// )
/// ```
enum MediaType {
  image,
  video,
}

class MediaThumbnail extends StatelessWidget {
  /// URL of the media thumbnail
  final String? imageUrl;
  
  /// Type of media (image or video)
  final MediaType mediaType;
  
  /// Width of the thumbnail
  final double? width;
  
  /// Height of the thumbnail
  final double? height;
  
  /// How to fit the image within the bounds
  final BoxFit fit;
  
  /// Border radius for rounded corners
  final double borderRadius;
  
  /// Number of remaining media items (for gallery indicators)
  final int? remainingCount;
  
  /// Video duration to display (if video)
  final Duration? videoDuration;
  
  /// Callback when thumbnail is tapped
  final VoidCallback? onTap;
  
  /// Whether to show loading indicator
  final bool showLoadingIndicator;
  
  /// Custom error widget
  final Widget? errorWidget;
  
  /// Custom placeholder widget
  final Widget? placeholderWidget;
  
  /// Whether to blur the thumbnail (for sensitive content)
  final bool blurred;
  
  /// Blur intensity
  final double blurIntensity;
  
  /// Custom overlay widget
  final Widget? customOverlay;

  const MediaThumbnail({
    super.key,
    this.imageUrl,
    this.mediaType = MediaType.image,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = 12.0,
    this.remainingCount,
    this.videoDuration,
    this.onTap,
    this.showLoadingIndicator = true,
    this.errorWidget,
    this.placeholderWidget,
    this.blurred = false,
    this.blurIntensity = 10.0,
    this.customOverlay,
  });

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final hasValidUrl = imageUrl != null && imageUrl!.isNotEmpty;
    
    return Semantics(
      label: _getSemanticLabel(),
      button: onTap != null,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: AppColors.greyLight,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(borderRadius),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Main Image
                if (hasValidUrl)
                  _buildImage()
                else
                  _buildPlaceholder(),
                
                // Blur overlay if needed
                if (blurred && hasValidUrl)
                  _buildBlurOverlay(),
                
                // Video indicator overlay
                if (mediaType == MediaType.video)
                  _buildVideoOverlay(),
                
                // Multiple images count overlay
                if (remainingCount != null && remainingCount! > 0)
                  _buildCountOverlay(),
                
                // Custom overlay
                if (customOverlay != null)
                  customOverlay!,
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getSemanticLabel() {
    String label = mediaType == MediaType.video ? 'Video thumbnail' : 'Image thumbnail';
    if (remainingCount != null && remainingCount! > 0) {
      label += ', +$remainingCount more';
    }
    if (videoDuration != null) {
      label += ', duration ${_formatDuration(videoDuration!)}';
    }
    return label;
  }

  Widget _buildImage() {
    return CachedNetworkImage(
      imageUrl: imageUrl!,
      fit: fit,
      placeholder: (context, url) => 
          placeholderWidget ?? _buildShimmerPlaceholder(),
      errorWidget: (context, url, error) => 
          errorWidget ?? _buildErrorWidget(),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 300),
    );
  }

  Widget _buildShimmerPlaceholder() {
    if (!showLoadingIndicator) {
      return Container(color: AppColors.greyLight);
    }
    
    return Shimmer.fromColors(
      baseColor: AppColors.greyLight,
      highlightColor: AppColors.white,
      child: Container(
        color: AppColors.greyLight,
      ),
    );
  }

  Widget _buildPlaceholder() {
    return placeholderWidget ?? Container(
      color: AppColors.greyLight,
      child: Center(
        child: Icon(
          mediaType == MediaType.video ? Icons.videocam : Icons.image,
          size: 32,
          color: AppColors.grey,
        ),
      ),
    );
  }

  Widget _buildErrorWidget() {
    return errorWidget ?? Container(
      color: AppColors.greyLight,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.broken_image_outlined,
              size: 32,
              color: AppColors.grey,
            ),
            const SizedBox(height: AppSpacings.xs),
            Text(
              'Failed to load',
              style: TextStyle(
                fontSize: AppTextSizes.sizeXs,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBlurOverlay() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.black.withOpacity(0.3),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blurIntensity,
          sigmaY: blurIntensity,
        ),
        child: Container(
          color: Colors.transparent,
        ),
      ),
    );
  }

  Widget _buildVideoOverlay() {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              AppColors.black.withOpacity(0.7),
            ],
            stops: const [0.5, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Play button in center
            Center(
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  size: 32,
                  color: AppColors.black,
                ),
              ),
            ),
            
            // Duration badge
            if (videoDuration != null)
              Positioned(
                right: AppSpacings.xs,
                bottom: AppSpacings.xs,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacings.xs,
                    vertical: AppSpacings.xxs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.black.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(AppSpacings.radiusXs),
                  ),
                  child: Text(
                    _formatDuration(videoDuration!),
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: AppTextSizes.sizeXxs,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountOverlay() {
    return Positioned.fill(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.black.withOpacity(0.6),
        ),
        child: Center(
          child: Text(
            '+$remainingCount',
            style: const TextStyle(
              color: AppColors.white,
              fontSize: AppTextSizes.sizeXxl,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}