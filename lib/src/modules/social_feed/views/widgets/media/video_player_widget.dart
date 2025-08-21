import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../../core/app_export.dart';

/// VideoPlayerWidget - Custom video player with AdventCircle branding
/// 
/// Features:
/// - Video thumbnail with play button overlay
/// - Custom controls (play/pause, progress, mute, fullscreen)
/// - Loading state with shimmer effect
/// - Error handling with retry
/// - Fullscreen support
/// - Accessibility features
/// 
/// Example usage:
/// ```dart
/// VideoPlayerWidget(
///   videoUrl: post.videoUrl,
///   thumbnailUrl: post.thumbnailUrl,
///   autoPlay: false,
///   looping: false,
///   onVideoEnd: () => print('Video ended'),
/// )
/// ```
class VideoPlayerWidget extends StatefulWidget {
  /// URL of the video to play
  final String videoUrl;
  
  /// URL of the thumbnail image
  final String? thumbnailUrl;
  
  /// Aspect ratio of the video
  final double aspectRatio;
  
  /// Whether to auto-play the video
  final bool autoPlay;
  
  /// Whether to loop the video
  final bool looping;
  
  /// Whether to show controls
  final bool showControls;
  
  /// Whether to mute by default
  final bool startMuted;
  
  /// Maximum height for the player
  final double? maxHeight;
  
  /// Border radius for the player
  final double borderRadius;
  
  /// Callback when video ends
  final VoidCallback? onVideoEnd;
  
  /// Callback when video starts playing
  final VoidCallback? onVideoStart;
  
  /// Custom placeholder widget
  final Widget? placeholder;
  
  /// Custom error widget
  final Widget? errorWidget;

  const VideoPlayerWidget({
    super.key,
    required this.videoUrl,
    this.thumbnailUrl,
    this.aspectRatio = 16 / 9,
    this.autoPlay = false,
    this.looping = false,
    this.showControls = true,
    this.startMuted = true,
    this.maxHeight,
    this.borderRadius = 12,
    this.onVideoEnd,
    this.onVideoStart,
    this.placeholder,
    this.errorWidget,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  bool _isInitialized = false;
  bool _isPlaying = false;
  bool _hasError = false;
  bool _showThumbnail = true;

  @override
  void initState() {
    super.initState();
    if (widget.autoPlay) {
      _initializeVideo();
    }
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  Future<void> _initializeVideo() async {
    try {
      setState(() {
        _hasError = false;
      });

      _videoController = VideoPlayerController.network(widget.videoUrl);
      
      await _videoController.initialize();
      
      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        aspectRatio: widget.aspectRatio,
        autoPlay: widget.autoPlay,
        looping: widget.looping,
        showControls: widget.showControls,
        startAt: Duration.zero,
        errorBuilder: (context, errorMessage) {
          return _buildErrorWidget(errorMessage);
        },
        customControls: _buildCustomControls(),
        materialProgressColors: ChewieProgressColors(
          playedColor: AppColors.primary,
          handleColor: AppColors.primary,
          backgroundColor: AppColors.greyLight,
          bufferedColor: AppColors.primaryLight.withOpacity(0.5),
        ),
        cupertinoProgressColors: ChewieProgressColors(
          playedColor: AppColors.primary,
          handleColor: AppColors.primary,
          backgroundColor: AppColors.greyLight,
          bufferedColor: AppColors.primaryLight.withOpacity(0.5),
        ),
      );

      if (widget.startMuted) {
        _videoController.setVolume(0.0);
      }

      _videoController.addListener(_videoListener);

      setState(() {
        _isInitialized = true;
        _showThumbnail = false;
      });

      if (widget.autoPlay) {
        _play();
      }
    } catch (e) {
      setState(() {
        _hasError = true;
      });
    }
  }

  void _videoListener() {
    final isPlaying = _videoController.value.isPlaying;
    if (isPlaying != _isPlaying) {
      setState(() {
        _isPlaying = isPlaying;
      });
      if (isPlaying) {
        widget.onVideoStart?.call();
      }
    }

    if (_videoController.value.position >= _videoController.value.duration &&
        _videoController.value.duration.inSeconds > 0) {
      widget.onVideoEnd?.call();
    }
  }

  void _play() {
    if (!_isInitialized) {
      _initializeVideo();
    } else {
      _videoController.play();
      setState(() {
        _showThumbnail = false;
      });
    }
  }

  void _pause() {
    _videoController.pause();
  }

  void _togglePlay() {
    if (_isPlaying) {
      _pause();
    } else {
      _play();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Video player',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: AspectRatio(
          aspectRatio: widget.aspectRatio,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Video player or thumbnail
              if (_showThumbnail && widget.thumbnailUrl != null)
                _buildThumbnail()
              else if (_isInitialized && _chewieController != null)
                Chewie(controller: _chewieController!)
              else if (!_hasError)
                _buildLoadingWidget()
              else
                _buildErrorWidget('Failed to load video'),

              // Play button overlay when not playing
              if (_showThumbnail || (!_isPlaying && _isInitialized))
                _buildPlayButtonOverlay(),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the video thumbnail
  Widget _buildThumbnail() {
    return Stack(
      fit: StackFit.expand,
      children: [
        CachedNetworkImage(
          imageUrl: widget.thumbnailUrl!,
          fit: BoxFit.cover,
          placeholder: (context, url) => _buildLoadingWidget(),
          errorWidget: (context, url, error) => _buildErrorWidget('Failed to load thumbnail'),
        ),
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withOpacity(0.3),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the play button overlay
  Widget _buildPlayButtonOverlay() {
    return GestureDetector(
      onTap: _togglePlay,
      child: Container(
        color: _showThumbnail ? Colors.transparent : Colors.black.withOpacity(0.3),
        child: Center(
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.9),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              _isPlaying ? Icons.pause : Icons.play_arrow,
              color: AppColors.white,
              size: 48,
            ),
          ),
        ),
      ),
    );
  }

  /// Builds custom video controls
  Widget _buildCustomControls() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.black.withOpacity(0.5),
            Colors.transparent,
            Colors.transparent,
            Colors.black.withOpacity(0.7),
          ],
          stops: const [0.0, 0.2, 0.8, 1.0],
        ),
      ),
      child: Column(
        children: [
          // Top bar with title and close button
          Container(
            padding: const EdgeInsets.all(8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.close, color: AppColors.white),
                  onPressed: () {
                    if (_chewieController?.isFullScreen ?? false) {
                      Navigator.pop(context);
                    }
                  },
                ),
                IconButton(
                  icon: Icon(
                    _videoController.value.volume > 0 ? Icons.volume_up : Icons.volume_off,
                    color: AppColors.white,
                  ),
                  onPressed: () {
                    setState(() {
                      _videoController.setVolume(
                        _videoController.value.volume > 0 ? 0.0 : 1.0,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          const Spacer(),
          // Bottom controls
          Container(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                // Progress bar
                VideoProgressIndicator(
                  _videoController,
                  allowScrubbing: true,
                  colors: VideoProgressColors(
                    playedColor: AppColors.secondary,
                    backgroundColor: AppColors.greyLight.withOpacity(0.5),
                    bufferedColor: AppColors.secondaryLight.withOpacity(0.5),
                  ),
                ),
                const SizedBox(height: 8),
                // Control buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: Icon(
                        _isPlaying ? Icons.pause : Icons.play_arrow,
                        color: AppColors.white,
                      ),
                      onPressed: _togglePlay,
                    ),
                    Text(
                      _formatDuration(_videoController.value.position),
                      style: const TextStyle(color: AppColors.white),
                    ),
                    Text(
                      '/',
                      style: const TextStyle(color: AppColors.white),
                    ),
                    Text(
                      _formatDuration(_videoController.value.duration),
                      style: const TextStyle(color: AppColors.white),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.fullscreen,
                        color: AppColors.white,
                      ),
                      onPressed: () {
                        _chewieController?.enterFullScreen();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the loading widget
  Widget _buildLoadingWidget() {
    return widget.placeholder ??
        Container(
          color: AppColors.greyLight,
          child: const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        );
  }

  /// Builds the error widget
  Widget _buildErrorWidget(String message) {
    return widget.errorWidget ??
        Container(
          color: AppColors.greyLight,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: AppColors.error,
                  size: 48,
                ),
                const SizedBox(height: 16),
                Text(
                  message,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _initializeVideo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        );
  }

  /// Formats duration to MM:SS format
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}