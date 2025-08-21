import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/app_spacings.dart';

/// Optimized loading shimmer widget for feed posts
/// 
/// Provides smooth loading states that match the actual post layout
/// for better user experience during data loading.
class FeedLoadingShimmer extends StatelessWidget {
  final int itemCount;
  
  const FeedLoadingShimmer({
    super.key,
    this.itemCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacings.sm,
        horizontal: AppSpacings.xs,
      ),
      itemCount: itemCount,
      separatorBuilder: (context, index) => SizedBox(height: AppSpacings.xs),
      itemBuilder: (context, index) => const PostLoadingShimmer(),
    );
  }
}

/// Individual post loading shimmer
class PostLoadingShimmer extends StatelessWidget {
  const PostLoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppSpacings.xs),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        elevation: 2,
        shadowColor: AppColors.shadowLight,
        child: Container(
          padding: EdgeInsets.all(AppSpacings.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Post header shimmer
              Row(
                children: [
                  // Avatar shimmer
                  _ShimmerBox(
                    width: 40,
                    height: 40,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  SizedBox(width: AppSpacings.sm),
                  
                  // User info shimmer
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ShimmerBox(
                          width: 120,
                          height: 16,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        const SizedBox(height: 4),
                        _ShimmerBox(
                          width: 80,
                          height: 12,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    ),
                  ),
                  
                  // Menu shimmer
                  _ShimmerBox(
                    width: 24,
                    height: 24,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ],
              ),
              
              SizedBox(height: AppSpacings.sm),
              
              // Content shimmer
              _ShimmerBox(
                width: double.infinity,
                height: 16,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 4),
              _ShimmerBox(
                width: MediaQuery.of(context).size.width * 0.7,
                height: 16,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 4),
              _ShimmerBox(
                width: MediaQuery.of(context).size.width * 0.5,
                height: 16,
                borderRadius: BorderRadius.circular(8),
              ),
              
              SizedBox(height: AppSpacings.sm),
              
              // Image shimmer (random chance)
              if (_shouldShowImageShimmer(context)) ...[
                _ShimmerBox(
                  width: double.infinity,
                  height: 200,
                  borderRadius: BorderRadius.circular(8),
                ),
                SizedBox(height: AppSpacings.sm),
              ],
              
              // Divider shimmer
              _ShimmerBox(
                width: double.infinity,
                height: 1,
                borderRadius: BorderRadius.zero,
              ),
              
              SizedBox(height: AppSpacings.sm),
              
              // Actions shimmer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ActionShimmer(),
                  _ActionShimmer(),
                  _ActionShimmer(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  bool _shouldShowImageShimmer(BuildContext context) {
    // Show image shimmer for 60% of loading posts
    final screenWidth = MediaQuery.of(context).size.width;
    return (screenWidth.hashCode % 5) >= 2;
  }
}

/// Action button shimmer
class _ActionShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ShimmerBox(
          width: 20,
          height: 20,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(width: 4),
        _ShimmerBox(
          width: 30,
          height: 14,
          borderRadius: BorderRadius.circular(7),
        ),
      ],
    );
  }
}

/// Base shimmer box component
class _ShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius borderRadius;
  
  const _ShimmerBox({
    required this.width,
    required this.height,
    required this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.greyLight,
      highlightColor: Colors.white.withOpacity(0.8),
      period: const Duration(milliseconds: 1500),
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.greyLight,
          borderRadius: borderRadius,
        ),
      ),
    );
  }
}

/// Create post bar loading shimmer
class CreatePostBarLoadingShimmer extends StatelessWidget {
  const CreatePostBarLoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacings.md,
        vertical: AppSpacings.sm,
      ),
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        elevation: 2,
        shadowColor: AppColors.shadowLight,
        child: Container(
          padding: EdgeInsets.all(AppSpacings.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              // Main input area shimmer
              Row(
                children: [
                  _ShimmerBox(
                    width: 32,
                    height: 32,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  SizedBox(width: AppSpacings.sm),
                  Expanded(
                    child: _ShimmerBox(
                      width: double.infinity,
                      height: 40,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: AppSpacings.sm),
              
              // Divider shimmer
              _ShimmerBox(
                width: double.infinity,
                height: 1,
                borderRadius: BorderRadius.zero,
              ),
              
              SizedBox(height: AppSpacings.sm),
              
              // Quick actions shimmer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _QuickActionShimmer(),
                  _QuickActionShimmer(),
                  _QuickActionShimmer(),
                  _QuickActionShimmer(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ShimmerBox(
          width: 20,
          height: 20,
          borderRadius: BorderRadius.circular(4),
        ),
        const SizedBox(width: 4),
        _ShimmerBox(
          width: 40,
          height: 14,
          borderRadius: BorderRadius.circular(7),
        ),
      ],
    );
  }
}