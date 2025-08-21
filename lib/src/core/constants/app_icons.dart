import 'package:flutter/material.dart';

/// App-wide icon constants for the AdventCircle app
/// All icon paths are organized by category for easy access
class AppIcons {
  AppIcons._();

  // Base path for all icons
  static const String _basePath = 'assets/icons';

  // ==================== Navigation Icons ====================
  static const String feed = '$_basePath/navigation/feed.png';
  static const String message = '$_basePath/navigation/message.png';
  static const String church = '$_basePath/navigation/church.png';
  static const String cart = '$_basePath/navigation/cart.png';
  static const String notification = '$_basePath/navigation/notification.png';
  static const String more = '$_basePath/navigation/more.png';

  // ==================== Action Icons ====================
  static const String like = '$_basePath/actions/like.png';
  static const String comment = '$_basePath/actions/comment.png';
  static const String share = '$_basePath/actions/share.png';
  static const String donation = '$_basePath/actions/donation.png';

  // ==================== Media Icons ====================
  static const String image = '$_basePath/media/image.png';
  static const String video = '$_basePath/media/video.png';
  static const String playButton = '$_basePath/media/play_button.png';

  // ==================== UI Icons ====================
  static const String arrow = '$_basePath/ui/arrow.png';
  static const String arrowBack = '$_basePath/ui/arrow_back.png';
  static const String filter = '$_basePath/ui/filter.png';
  static const String search = '$_basePath/ui/search.png';
  static const String sortBy = '$_basePath/ui/sort_by.png';
  static const String cross = '$_basePath/ui/cross.png';
  static const String event = '$_basePath/ui/event.png';
  static const String map = '$_basePath/ui/map.png';
  static const String profile = '$_basePath/ui/profile.png';

  // ==================== App Logo ====================
  static const String appLogo = '$_basePath/app_icon.png';

  // ==================== Material Icons (Flutter Built-in) ====================
  // These are commonly used Material Icons that don't require assets
  static const IconData homeIcon = Icons.home;
  static const IconData messageIcon = Icons.message;
  static const IconData churchIcon = Icons.church;
  static const IconData marketplaceIcon = Icons.shopping_cart;
  static const IconData menuIcon = Icons.grid_view;
  
  static const IconData likeOutlined = Icons.favorite_border;
  static const IconData likeFilled = Icons.favorite;
  static const IconData commentIcon = Icons.comment_outlined;
  static const IconData shareIcon = Icons.share_outlined;
  static const IconData prayerIcon = Icons.volunteer_activism;
  
  static const IconData cameraIcon = Icons.camera_alt;
  static const IconData galleryIcon = Icons.photo_library;
  static const IconData videoIcon = Icons.videocam;
  static const IconData attachIcon = Icons.attach_file;
  
  static const IconData moreVertIcon = Icons.more_vert;
  static const IconData moreHorizIcon = Icons.more_horiz;
  static const IconData closeIcon = Icons.close;
  static const IconData checkIcon = Icons.check;
  static const IconData addIcon = Icons.add;
  static const IconData removeIcon = Icons.remove;
  
  static const IconData locationIcon = Icons.location_on;
  static const IconData calendarIcon = Icons.calendar_today;
  static const IconData timeIcon = Icons.access_time;
  static const IconData peopleIcon = Icons.people;
  
  static const IconData verifiedIcon = Icons.verified;
  static const IconData privacyIcon = Icons.lock;
  static const IconData publicIcon = Icons.public;
  
  static const IconData errorIcon = Icons.error_outline;
  static const IconData warningIcon = Icons.warning_amber_outlined;
  static const IconData infoIcon = Icons.info_outline;
  static const IconData successIcon = Icons.check_circle_outline;

  // ==================== Helper Methods ====================
  
  /// Get icon asset as Image widget with optional color and size
  static Widget getIcon(
    String iconPath, {
    double? size,
    Color? color,
    BoxFit? fit,
  }) {
    return Image.asset(
      iconPath,
      width: size,
      height: size,
      color: color,
      fit: fit ?? BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Icon(
          Icons.image_not_supported,
          size: size,
          color: color ?? Colors.grey,
        );
      },
    );
  }

  /// Get navigation icon by index
  static String getNavigationIcon(int index) {
    switch (index) {
      case 0:
        return feed;
      case 1:
        return message;
      case 2:
        return church;
      case 3:
        return cart;
      case 4:
        return more;
      default:
        return feed;
    }
  }

  /// Get navigation label by index
  static String getNavigationLabel(int index) {
    switch (index) {
      case 0:
        return 'Feed';
      case 1:
        return 'Message';
      case 2:
        return 'Church';
      case 3:
        return 'Marketplace';
      case 4:
        return 'Menu';
      default:
        return 'Feed';
    }
  }
}