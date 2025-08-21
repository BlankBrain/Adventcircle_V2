import 'package:flutter/material.dart';
import '../../../../../core/app_export.dart';

/// Post actions widget for user interactions
/// 
/// Displays action buttons for like, comment, share, and optional prayer button.
/// Includes animations for the like button and proper accessibility features.
/// 
/// Example usage:
/// ```dart
/// PostActions(
///   likeCount: 120,
///   commentCount: 25,
///   shareCount: 10,
///   isLiked: false,
///   isPrayerPost: false,
///   prayerCount: 5,
///   onLike: () => controller.toggleLike(),
///   onComment: () => controller.openComments(),
///   onShare: () => controller.sharePost(),
///   onPrayer: () => controller.addPrayer(),
/// )
/// ```
class PostActions extends StatefulWidget {
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isLiked;
  final bool isPrayerPost;
  final int? prayerCount;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  final VoidCallback? onPrayer;
  
  const PostActions({
    Key? key,
    required this.likeCount,
    required this.commentCount,
    required this.shareCount,
    this.isLiked = false,
    this.isPrayerPost = false,
    this.prayerCount,
    this.onLike,
    this.onComment,
    this.onShare,
    this.onPrayer,
  }) : super(key: key);
  
  @override
  State<PostActions> createState() => _PostActionsState();
}

class _PostActionsState extends State<PostActions> with SingleTickerProviderStateMixin {
  late AnimationController _likeAnimationController;
  late Animation<double> _likeScaleAnimation;
  bool _isLikeAnimating = false;
  
  @override
  void initState() {
    super.initState();
    _likeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _likeScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(
      parent: _likeAnimationController,
      curve: Curves.elasticOut,
    ));
  }
  
  @override
  void dispose() {
    _likeAnimationController.dispose();
    super.dispose();
  }
  
  void _handleLike() {
    if (widget.onLike != null) {
      setState(() {
        _isLikeAnimating = true;
      });
      
      _likeAnimationController.forward().then((_) {
        _likeAnimationController.reverse().then((_) {
          setState(() {
            _isLikeAnimating = false;
          });
        });
      });
      
      widget.onLike!();
    }
  }
  
  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1)}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1)}k';
    }
    return count.toString();
  }
  
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Like Button
        _ActionButton(
          icon: AnimatedBuilder(
            animation: _likeScaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _isLikeAnimating ? _likeScaleAnimation.value : 1.0,
                child: Icon(
                  widget.isLiked ? Icons.favorite : Icons.favorite_border,
                  size: 20,
                  color: widget.isLiked ? AppColors.error : AppColors.textSecondary,
                ),
              );
            },
          ),
          label: _formatCount(widget.likeCount),
          onTap: _handleLike,
          semanticLabel: widget.isLiked 
              ? 'Unlike post, ${widget.likeCount} likes' 
              : 'Like post, ${widget.likeCount} likes',
        ),
        
        // Comment Button
        _ActionButton(
          icon: Icon(
            Icons.chat_bubble_outline,
            size: 20,
            color: AppColors.textSecondary,
          ),
          label: _formatCount(widget.commentCount),
          onTap: widget.onComment,
          semanticLabel: 'Comment on post, ${widget.commentCount} comments',
        ),
        
        // Share Button
        _ActionButton(
          icon: Icon(
            Icons.share_outlined,
            size: 20,
            color: AppColors.textSecondary,
          ),
          label: widget.shareCount > 0 ? _formatCount(widget.shareCount) : 'Share',
          onTap: widget.onShare,
          semanticLabel: 'Share post, ${widget.shareCount} shares',
        ),
        
        // Prayer Button (optional)
        if (widget.isPrayerPost) ...[
          _ActionButton(
            icon: Icon(
              Icons.volunteer_activism,
              size: 20,
              color: AppColors.secondary,
            ),
            label: widget.prayerCount != null 
                ? _formatCount(widget.prayerCount!) 
                : 'Pray',
            onTap: widget.onPrayer,
            semanticLabel: 'Pray for this request, ${widget.prayerCount ?? 0} prayers',
          ),
        ],
      ],
    );
  }
}

/// Individual action button widget
class _ActionButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback? onTap;
  final String? semanticLabel;
  
  const _ActionButton({
    Key? key,
    required this.icon,
    required this.label,
    this.onTap,
    this.semanticLabel,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacings.sm,
              vertical: AppSpacings.xs,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                icon,
                const SizedBox(width: 6),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}