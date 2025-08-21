import 'package:flutter/material.dart';
import '../../../../../core/app_export.dart';
import '../../../../../models/remote_response/post_model.dart';
import '../media/media_gallery.dart';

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
  final PostModel? postModel; // For enhanced rendering based on post type
  
  const PostContent({
    Key? key,
    this.content,
    this.images,
    this.videoUrl,
    this.videoThumbnail,
    this.linkPreview,
    this.postModel,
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
    
    // Special handling for job posts
    if (widget.postModel?.type == PostType.job) {
      return _buildJobPostContent(text);
    }
    
    final needsExpansion = text.length > _maxCharacters;
    
    if (!needsExpansion) {
      return Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          color: AppColors.textPrimary,
          height: 1.5,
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
            height: 1.5,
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

  Widget _buildJobPostContent(String text) {
    return Container(
      padding: const EdgeInsets.all(AppSpacings.sm),
      margin: const EdgeInsets.symmetric(horizontal: AppSpacings.xs),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: AppSpacings.borderRadiusSm,
        border: Border.all(
          color: AppColors.primary.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Job post type indicator
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacings.xs,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: AppSpacings.borderRadiusXs,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.work_rounded,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Job Opening',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (widget.postModel?.metadata?['jobType'] != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacings.xs,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.1),
                    borderRadius: AppSpacings.borderRadiusXs,
                    border: Border.all(
                      color: AppColors.secondary.withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    widget.postModel!.metadata!['jobType'].toString().toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacings.sm),
          
          // Job content with better formatting
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isExpanded || text.length <= _maxCharacters * 2 ? text : '${text.substring(0, _maxCharacters * 2)}...',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textPrimary,
                  height: 1.5,
                ),
              ),
              if (text.length > _maxCharacters * 2) ...[
                const SizedBox(height: 4),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                  child: Text(
                    _isExpanded ? 'Show Less' : 'View Full Details',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
          
          // Job metadata if available
          if (widget.postModel?.metadata != null) ...[
            const SizedBox(height: AppSpacings.sm),
            _buildJobMetadata(),
          ],
        ],
      ),
    );
  }

  Widget _buildJobMetadata() {
    final metadata = widget.postModel!.metadata!;
    
    return Container(
      padding: const EdgeInsets.all(AppSpacings.xs),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: AppSpacings.borderRadiusXs,
        border: Border.all(
          color: AppColors.divider,
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (metadata['location'] != null)
            _buildMetadataRow(
              Icons.location_on_rounded,
              'Location',
              metadata['location'].toString(),
            ),
          if (metadata['department'] != null)
            _buildMetadataRow(
              Icons.business_rounded,
              'Department',
              metadata['department'].toString(),
            ),
          if (metadata['salary'] != null)
            _buildMetadataRow(
              Icons.attach_money_rounded,
              'Salary',
              metadata['salary'].toString(),
            ),
          if (metadata['hoursPerWeek'] != null)
            _buildMetadataRow(
              Icons.schedule_rounded,
              'Hours/Week',
              '${metadata['hoursPerWeek']} hours',
            ),
          if (metadata['contactEmail'] != null)
            _buildMetadataRow(
              Icons.email_rounded,
              'Contact',
              metadata['contactEmail'].toString(),
              isClickable: true,
            ),
        ],
      ),
    );
  }

  Widget _buildMetadataRow(
    IconData icon,
    String label,
    String value, {
    bool isClickable = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 14,
            color: AppColors.primary.withOpacity(0.7),
          ),
          const SizedBox(width: 6),
          Text(
            '$label:',
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12,
                color: isClickable ? AppColors.primary : AppColors.textPrimary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildImageContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacings.xs),
      child: MediaGallery(
        imageUrls: widget.images!,
        maxHeight: 400,
        heroTag: widget.postModel?.id != null ? 'post_${widget.postModel!.id}' : null,
        onImageTap: (index) {
          // Handle image tap if needed
        },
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