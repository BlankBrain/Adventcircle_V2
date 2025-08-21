import 'package:flutter/material.dart';

enum PostType {
  text,
  image,
  video,
  prayer,
  testimony,
  announcement,
  devotional,
  event,
  job,
}

extension PostTypeExtension on PostType {
  String get name {
    switch (this) {
      case PostType.text:
        return 'Text';
      case PostType.image:
        return 'Image';
      case PostType.video:
        return 'Video';
      case PostType.prayer:
        return 'Prayer Request';
      case PostType.testimony:
        return 'Testimony';
      case PostType.announcement:
        return 'Announcement';
      case PostType.devotional:
        return 'Devotional';
      case PostType.event:
        return 'Event';
      case PostType.job:
        return 'Job Posting';
    }
  }
  
  IconData get icon {
    switch (this) {
      case PostType.text:
        return Icons.text_fields_rounded;
      case PostType.image:
        return Icons.image_rounded;
      case PostType.video:
        return Icons.videocam_rounded;
      case PostType.prayer:
        return Icons.spa_rounded;
      case PostType.testimony:
        return Icons.favorite_rounded;
      case PostType.announcement:
        return Icons.campaign_rounded;
      case PostType.devotional:
        return Icons.menu_book_rounded;
      case PostType.event:
        return Icons.event_rounded;
      case PostType.job:
        return Icons.work_rounded;
    }
  }
  
  Color get color {
    switch (this) {
      case PostType.text:
        return Colors.blue;
      case PostType.image:
        return Colors.green;
      case PostType.video:
        return Colors.red;
      case PostType.prayer:
        return Colors.purple;
      case PostType.testimony:
        return Colors.orange;
      case PostType.announcement:
        return Colors.indigo;
      case PostType.devotional:
        return Colors.teal;
      case PostType.event:
        return Colors.pink;
      case PostType.job:
        return Colors.brown;
    }
  }
  
  static PostType fromString(String type) {
    switch (type.toLowerCase()) {
      case 'text':
        return PostType.text;
      case 'image':
        return PostType.image;
      case 'video':
        return PostType.video;
      case 'prayer':
        return PostType.prayer;
      case 'testimony':
        return PostType.testimony;
      case 'announcement':
        return PostType.announcement;
      case 'devotional':
        return PostType.devotional;
      case 'event':
        return PostType.event;
      case 'job':
        return PostType.job;
      default:
        return PostType.text;
    }
  }
}