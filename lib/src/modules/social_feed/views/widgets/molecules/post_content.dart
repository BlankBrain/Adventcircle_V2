import 'package:flutter/material.dart';
import '../../../../../core/app_export.dart';

/// Post content widget for displaying text, images, videos, and link previews
/// 
/// Handles multiple content types with proper layout and interactions:
/// - Text with expandable "See More" functionality
/// - Single or multiple images in a grid layout
/// - Video with thumbnail and play button overlay
/// - Link preview cards with image and description
/// 
/// Example usage:
/// ```dart
/// PostContent(
///   content: 'Blessed Sabbath everyone! May God bless your worship today.',
///   images: ['image1.jpg', 'image2.jpg', 'image3.jpg'],
///   videoUrl: null,
///   linkPreview: {
///     'title': 'Article Title',
///     'description': 'Article description...',
///     'image': 'preview.jpg',
///     'url': 'https://example.com'
///   },
/// )
/// ```
class PostContent extends StatefulWidget {
  final String? content;
  final List<String>? images;
  final String? videoUrl;
  final String? videoThumbnail;
  final Map<String, String>? linkPreview;
  
  const PostContent({
    Key? key,
    this.content,
    this.images,
    this.videoUrl,
    this.videoThumbnail,
    this.linkPreview,
  }) : super(key: key);
  
  @override
  State<PostContent> createState() => _PostContentState();
}

class _PostContentState extends State<PostContent> {
  bool _isExpanded = false;
  static const int _maxLines = 3;
  static const int _maxCharacters = 200;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text Content
        if (widget.content != null && widget.content!.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacings.md,
              vertical: AppSpacings.xs,
            ),
            child: _buildTextContent(),
          ),
        ],
        
        // Images
        if (widget.images != null && widget.images!.isNotEmpty) ...[
          const SizedBox(height: AppSpacings.xs),
          _buildImageContent(),
        ],
        
        // Video
        if (widget.videoUrl != null) ...[
          const SizedBox(height: AppSpacings.xs),
          _buildVideoContent(),
        ],
        
        // Link Preview
        if (widget.linkPreview != null) ...[
          const SizedBox(height: AppSpacings.xs),
          _buildLinkPreview(),
        ],
        
        const SizedBox(height: AppSpacings.sm),
      ],
    );
  }
  
  Widget _buildTextContent() {
    final text = widget.content!;
    final needsExpansion = text.length > _maxCharacters;
    
    if (!needsExpansion) {
      return Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.textPrimary,
          height: 1.4,
        ),
      );
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _isExpanded ? text : '${text.substring(0, _maxCharacters)}...',
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textPrimary,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Text(
            _isExpanded ? 'See Less' : 'See More',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildImageContent() {
    final imageCount = widget.images!.length;
    
    if (imageCount == 1) {
      return _buildSingleImage(widget.images![0]);
    } else if (imageCount == 2) {
      return _buildTwoImages();
    } else if (imageCount == 3) {
      return _buildThreeImages();
    } else {
      return _buildMultipleImages();
    }
  }
  
  Widget _buildSingleImage(String imageUrl) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: AppColors.greyLight,
          child: const Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          color: AppColors.greyLight,
          child: const Icon(
            Icons.image_not_supported,
            color: AppColors.grey,
            size: 48,
          ),
        ),
      ),
    );
  }
  
  Widget _buildTwoImages() {
    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            child: _buildImageWithPadding(widget.images![0], 0, 2, 0, 0),
          ),
          Expanded(
            child: _buildImageWithPadding(widget.images![1], 2, 0, 0, 0),
          ),
        ],
      ),
    );
  }
  
  Widget _buildThreeImages() {
    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: _buildImageWithPadding(widget.images![0], 0, 2, 0, 0),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: _buildImageWithPadding(widget.images![1], 2, 0, 0, 2),
                ),
                Expanded(
                  child: _buildImageWithPadding(widget.images![2], 2, 0, 2, 0),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildMultipleImages() {
    return SizedBox(
      height: 200,
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: _buildImageWithPadding(widget.images![0], 0, 2, 0, 2),
                ),
                Expanded(
                  child: _buildImageWithPadding(widget.images![1], 0, 2, 2, 0),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: _buildImageWithPadding(widget.images![2], 2, 0, 0, 2),
                ),
                Expanded(
                  child: Stack(
                    children: [
                      _buildImageWithPadding(widget.images![3], 2, 0, 2, 0),
                      if (widget.images!.length > 4)
                        Container(
                          margin: const EdgeInsets.fromLTRB(2, 2, 0, 0),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                          ),
                          child: Center(
                            child: Text(
                              '+${widget.images!.length - 4}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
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
  
  Widget _buildImageWithPadding(
    String imageUrl,
    double left,
    double right,
    double top,
    double bottom,
  ) {
    return Container(
      margin: EdgeInsets.fromLTRB(left, top, right, bottom),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: AppColors.greyLight,
        ),
        errorWidget: (context, url, error) => Container(
          color: AppColors.greyLight,
          child: const Icon(
            Icons.image_not_supported,
            color: AppColors.grey,
            size: 24,
          ),
        ),
      ),
    );
  }
  
  Widget _buildVideoContent() {
    return Stack(
      alignment: Alignment.center,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.black,
              image: widget.videoThumbnail != null
                  ? DecorationImage(
                      image: CachedNetworkImageProvider(widget.videoThumbnail!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: widget.videoThumbnail == null
                ? const Center(
                    child: Icon(
                      Icons.videocam,
                      color: AppColors.grey,
                      size: 48,
                    ),
                  )
                : null,
          ),
        ),
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.7),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 36,
          ),
        ),
      ],
    );
  }
  
  Widget _buildLinkPreview() {
    final preview = widget.linkPreview!;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacings.md),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.divider),
        borderRadius: AppSpacings.borderRadiusSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (preview['image'] != null)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: CachedNetworkImage(
                imageUrl: preview['image']!,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.greyLight,
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.greyLight,
                  child: const Icon(
                    Icons.link,
                    color: AppColors.grey,
                    size: 32,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(AppSpacings.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (preview['title'] != null)
                  Text(
                    preview['title']!,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                if (preview['description'] != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    preview['description']!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (preview['url'] != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    preview['url']!,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.primary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}