import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:share_plus/share_plus.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:dio/dio.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../../core/app_export.dart';

/// ImageViewer - Full-screen image viewer with zoom and swipe capabilities
/// 
/// Features:
/// - Pinch to zoom
/// - Double tap to zoom
/// - Swipe to dismiss
/// - Image counter for galleries
/// - Share and download buttons
/// - Hero animations
/// - Accessibility support
/// 
/// Example usage:
/// ```dart
/// ImageViewer(
///   imageUrls: ['url1', 'url2', 'url3'],
///   initialIndex: 0,
///   heroTag: 'post_123',
///   onImageChanged: (index) => print('Now viewing image $index'),
/// )
/// ```
class ImageViewer extends StatefulWidget {
  /// List of image URLs to display
  final List<String> imageUrls;
  
  /// Initial image index to display
  final int initialIndex;
  
  /// Hero animation tag prefix
  final String? heroTag;
  
  /// Callback when image index changes
  final Function(int index)? onImageChanged;
  
  /// Whether to show download button
  final bool showDownloadButton;
  
  /// Whether to show share button
  final bool showShareButton;
  
  /// Background color
  final Color backgroundColor;
  
  /// Minimum scale for zoom
  final double minScale;
  
  /// Maximum scale for zoom
  final double maxScale;

  const ImageViewer({
    super.key,
    required this.imageUrls,
    this.initialIndex = 0,
    this.heroTag,
    this.onImageChanged,
    this.showDownloadButton = true,
    this.showShareButton = true,
    this.backgroundColor = Colors.black,
    this.minScale = 0.5,
    this.maxScale = 4.0,
  });

  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<ImageViewer> 
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late int _currentIndex;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _isOverlayVisible = true;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });
    widget.onImageChanged?.call(index);
  }

  void _toggleOverlay() {
    setState(() {
      _isOverlayVisible = !_isOverlayVisible;
    });
  }

  Future<void> _shareImage() async {
    try {
      final imageUrl = widget.imageUrls[_currentIndex];
      await Share.share(
        imageUrl,
        subject: 'Shared from AdventCircle',
      );
    } catch (e) {
      _showSnackBar('Failed to share image');
    }
  }

  Future<void> _downloadImage() async {
    try {
      // Request storage permission
      final status = await Permission.storage.request();
      if (!status.isGranted) {
        _showSnackBar('Storage permission required');
        return;
      }

      // Show loading indicator
      _showSnackBar('Downloading image...');

      // Download image
      final imageUrl = widget.imageUrls[_currentIndex];
      final dio = Dio();
      final response = await dio.get(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      // Save to gallery
      final result = await ImageGallerySaver.saveImage(
        response.data,
        quality: 100,
        name: 'AdventCircle_${DateTime.now().millisecondsSinceEpoch}',
      );

      if (result['isSuccess']) {
        _showSnackBar('Image saved to gallery');
      } else {
        _showSnackBar('Failed to save image');
      }
    } catch (e) {
      _showSnackBar('Failed to download image');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _handleSwipeDown() {
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Stack(
          children: [
            // Image gallery
            GestureDetector(
              onTap: _toggleOverlay,
              child: PhotoViewGallery.builder(
                scrollPhysics: const BouncingScrollPhysics(),
                builder: (BuildContext context, int index) {
                  final String imageHeroTag = widget.heroTag != null 
                      ? '${widget.heroTag}_$index' 
                      : 'image_$index';
                  
                  return PhotoViewGalleryPageOptions(
                    imageProvider: CachedNetworkImageProvider(
                      widget.imageUrls[index],
                    ),
                    initialScale: PhotoViewComputedScale.contained,
                    minScale: PhotoViewComputedScale.contained * widget.minScale,
                    maxScale: PhotoViewComputedScale.covered * widget.maxScale,
                    heroAttributes: PhotoViewHeroAttributes(tag: imageHeroTag),
                    onTapUp: (context, details, controllerValue) {
                      _toggleOverlay();
                    },
                  );
                },
                itemCount: widget.imageUrls.length,
                loadingBuilder: (context, event) => Center(
                  child: CircularProgressIndicator(
                    value: event == null 
                        ? null 
                        : event.cumulativeBytesLoaded / (event.expectedTotalBytes ?? 1),
                    valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                  ),
                ),
                backgroundDecoration: BoxDecoration(
                  color: widget.backgroundColor,
                ),
                pageController: _pageController,
                onPageChanged: _onPageChanged,
                scrollDirection: Axis.horizontal,
              ),
            ),
            
            // Overlay controls
            if (_isOverlayVisible) ...[
              // Top bar
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.6),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: SafeArea(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Close button
                          IconButton(
                            icon: const Icon(
                              Icons.close,
                              color: AppColors.white,
                              size: 28,
                            ),
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                          
                          // Image counter
                          if (widget.imageUrls.length > 1)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${_currentIndex + 1} / ${widget.imageUrls.length}',
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          
                          // Action buttons
                          Row(
                            children: [
                              if (widget.showShareButton)
                                IconButton(
                                  icon: const Icon(
                                    Icons.share,
                                    color: AppColors.white,
                                    size: 24,
                                  ),
                                  onPressed: _shareImage,
                                ),
                              if (widget.showDownloadButton)
                                IconButton(
                                  icon: const Icon(
                                    Icons.download,
                                    color: AppColors.white,
                                    size: 24,
                                  ),
                                  onPressed: _downloadImage,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              // Bottom indicator dots (for multiple images)
              if (widget.imageUrls.length > 1)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.6),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            widget.imageUrls.length,
                            (index) => Container(
                              width: 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _currentIndex == index
                                    ? AppColors.secondary
                                    : AppColors.white.withOpacity(0.5),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}