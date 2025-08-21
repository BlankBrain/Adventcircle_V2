import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/app_export.dart';
import '../molecules/post_header.dart';
import '../molecules/post_actions.dart';

/// Church event post card widget for announcements and gatherings
/// 
/// Displays church events with details, RSVP functionality, and attendee tracking.
/// Designed to foster community engagement and participation in church activities.
/// 
/// Features:
/// - Event organizer/church header
/// - Event banner image
/// - Event title and description
/// - Date, time, and location details
/// - RSVP and Interested buttons
/// - Attendee count display
/// - Standard post interactions
/// 
/// Example usage:
/// ```dart
/// EventPostCard(
///   organizerAvatar: 'https://example.com/church-logo.jpg',
///   organizerName: 'Youth Ministry - Central SDA',
///   isVerified: true,
///   timestamp: '3 hours ago',
///   eventTitle: 'Youth Sabbath Program',
///   eventDescription: 'Join us for a special youth-led worship service...',
///   eventBanner: 'https://example.com/event-banner.jpg',
///   eventDate: DateTime(2024, 4, 15),
///   eventTime: '9:30 AM',
///   eventLocation: 'Central SDA Church, Main Hall',
///   attendeeCount: 45,
///   isAttending: false,
///   isInterested: false,
///   likeCount: 234,
///   commentCount: 12,
///   shareCount: 8,
///   isLiked: false,
///   onRsvp: () => controller.toggleRsvp(eventId),
///   onInterested: () => controller.toggleInterested(eventId),
///   onLike: () => controller.toggleLike(postId),
///   onComment: () => controller.openComments(postId),
///   onShare: () => controller.sharePost(postId),
/// )
/// ```
class EventPostCard extends StatelessWidget {
  // Organizer properties
  final String organizerAvatar;
  final String organizerName;
  final bool isVerified;
  final String timestamp;
  final VoidCallback? onMenuTap;
  final VoidCallback? onOrganizerTap;
  
  // Event properties
  final String eventTitle;
  final String eventDescription;
  final String? eventBanner;
  final DateTime eventDate;
  final String eventTime;
  final String eventLocation;
  final int attendeeCount;
  final bool isAttending;
  final bool isInterested;
  final VoidCallback onRsvp;
  final VoidCallback onInterested;
  final VoidCallback? onLocationTap;
  
  // Post interaction properties
  final int likeCount;
  final int commentCount;
  final int shareCount;
  final bool isLiked;
  final VoidCallback? onLike;
  final VoidCallback? onComment;
  final VoidCallback? onShare;
  
  // Card properties
  final EdgeInsets? margin;
  final VoidCallback? onCardTap;
  
  const EventPostCard({
    Key? key,
    required this.organizerAvatar,
    required this.organizerName,
    this.isVerified = false,
    required this.timestamp,
    this.onMenuTap,
    this.onOrganizerTap,
    required this.eventTitle,
    required this.eventDescription,
    this.eventBanner,
    required this.eventDate,
    required this.eventTime,
    required this.eventLocation,
    required this.attendeeCount,
    this.isAttending = false,
    this.isInterested = false,
    required this.onRsvp,
    required this.onInterested,
    this.onLocationTap,
    required this.likeCount,
    required this.commentCount,
    required this.shareCount,
    this.isLiked = false,
    this.onLike,
    this.onComment,
    this.onShare,
    this.margin,
    this.onCardTap,
  }) : super(key: key);
  
  String get formattedDate {
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    final weekdays = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday', 
      'Friday', 'Saturday', 'Sunday'
    ];
    
    return '${weekdays[eventDate.weekday - 1]}, ${months[eventDate.month - 1]} ${eventDate.day}, ${eventDate.year}';
  }
  
  bool get isEventPassed => eventDate.isBefore(DateTime.now());
  
  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Event post by $organizerName for $eventTitle',
      child: Container(
        margin: margin ?? AppSpacings.paddingVerticalXs,
        child: Material(
          color: AppColors.surface,
          borderRadius: AppSpacings.borderRadiusMd,
          elevation: 2,
          shadowColor: AppColors.shadowLight,
          child: InkWell(
            onTap: onCardTap,
            borderRadius: AppSpacings.borderRadiusMd,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: AppSpacings.borderRadiusMd,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Post Header
                  Padding(
                    padding: EdgeInsets.only(
                      left: AppSpacings.md,
                      right: AppSpacings.xs,
                      top: AppSpacings.sm,
                      bottom: AppSpacings.xs,
                    ),
                    child: PostHeader(
                      userAvatar: organizerAvatar,
                      userName: organizerName,
                      isVerified: isVerified,
                      timestamp: timestamp,
                      onMenuTap: onMenuTap,
                      onUserTap: onOrganizerTap,
                    ),
                  ),
                  
                  // Event Banner
                  if (eventBanner != null)
                    Container(
                      width: double.infinity,
                      height: 200,
                      child: Stack(
                        children: [
                          CachedNetworkImage(
                            imageUrl: eventBanner!,
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Container(
                              color: AppColors.greyLight,
                              child: const Center(
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: AppColors.greyLight,
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                color: AppColors.grey,
                                size: 48,
                              ),
                            ),
                          ),
                          if (isEventPassed)
                            Container(
                              color: Colors.black.withOpacity(0.5),
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacings.md,
                                    vertical: AppSpacings.xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.black.withOpacity(0.7),
                                    borderRadius: AppSpacings.borderRadiusSm,
                                  ),
                                  child: Text(
                                    'Event Ended',
                                    style: TextStyle(
                                      color: AppColors.white,
                                      fontSize: AppTextSizes.medium,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  
                  // Event Details
                  Padding(
                    padding: const EdgeInsets.all(AppSpacings.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Event Title
                        Text(
                          eventTitle,
                          style: TextStyle(
                            fontSize: AppTextSizes.large,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: AppSpacings.xs),
                        
                        // Event Description
                        Text(
                          eventDescription,
                          style: TextStyle(
                            fontSize: AppTextSizes.medium,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: AppSpacings.md),
                        
                        // Date and Time
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 18,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: AppSpacings.xs),
                            Expanded(
                              child: Text(
                                '$formattedDate at $eventTime',
                                style: TextStyle(
                                  fontSize: AppTextSizes.medium,
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: AppSpacings.sm),
                        
                        // Location
                        InkWell(
                          onTap: onLocationTap,
                          child: Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 18,
                                color: AppColors.primary,
                              ),
                              SizedBox(width: AppSpacings.xs),
                              Expanded(
                                child: Text(
                                  eventLocation,
                                  style: TextStyle(
                                    fontSize: AppTextSizes.medium,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                    decoration: onLocationTap != null 
                                        ? TextDecoration.underline 
                                        : TextDecoration.none,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: AppSpacings.sm),
                        
                        // Attendee Count
                        if (attendeeCount > 0)
                          Row(
                            children: [
                              Icon(
                                Icons.people_outline,
                                size: 18,
                                color: AppColors.textSecondary,
                              ),
                              SizedBox(width: AppSpacings.xs),
                              Text(
                                '$attendeeCount ${attendeeCount == 1 ? "person" : "people"} attending',
                                style: TextStyle(
                                  fontSize: AppTextSizes.small,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  
                  // RSVP Buttons
                  if (!isEventPassed)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacings.md),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: onRsvp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isAttending 
                                    ? AppColors.primary 
                                    : AppColors.greyLight,
                                foregroundColor: isAttending 
                                    ? AppColors.white 
                                    : AppColors.textPrimary,
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacings.sm,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppSpacings.borderRadiusSm,
                                ),
                                elevation: 0,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isAttending 
                                        ? Icons.check_circle_outline 
                                        : Icons.event_available,
                                    size: 18,
                                  ),
                                  SizedBox(width: AppSpacings.xs),
                                  Text(
                                    isAttending ? 'Attending' : 'RSVP',
                                    style: TextStyle(
                                      fontSize: AppTextSizes.medium,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: AppSpacings.sm),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: onInterested,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: isInterested 
                                    ? AppColors.primary 
                                    : AppColors.textSecondary,
                                side: BorderSide(
                                  color: isInterested 
                                      ? AppColors.primary 
                                      : AppColors.greyLight,
                                  width: 1.5,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: AppSpacings.sm,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: AppSpacings.borderRadiusSm,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    isInterested 
                                        ? Icons.star 
                                        : Icons.star_border,
                                    size: 18,
                                  ),
                                  SizedBox(width: AppSpacings.xs),
                                  Text(
                                    'Interested',
                                    style: TextStyle(
                                      fontSize: AppTextSizes.medium,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  if (!isEventPassed)
                    SizedBox(height: AppSpacings.md),
                  
                  // Divider
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacings.md),
                    child: Divider(
                      height: 1,
                      thickness: 0.5,
                      color: AppColors.divider,
                    ),
                  ),
                  
                  // Post Actions
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacings.xs,
                      vertical: AppSpacings.xxs,
                    ),
                    child: PostActions(
                      likeCount: likeCount,
                      commentCount: commentCount,
                      shareCount: shareCount,
                      isLiked: isLiked,
                      isPrayerPost: false,
                      onLike: onLike,
                      onComment: onComment,
                      onShare: onShare,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}