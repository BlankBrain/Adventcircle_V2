import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../core/app_export.dart';

/// TimestampWidget - A smart relative time display widget
/// 
/// Features:
/// - Automatic relative time formatting ("2 hours ago", "Yesterday")
/// - Auto-updates for recent times (< 1 hour)
/// - Tap to show full date/time in a tooltip
/// - Customizable update intervals
/// - Accessibility support
/// 
/// Example usage:
/// ```dart
/// TimestampWidget(
///   dateTime: post.createdAt,
///   prefix: 'Posted',
///   onTap: () => showFullDate(),
/// )
/// ```
class TimestampWidget extends StatefulWidget {
  /// The DateTime to display
  final DateTime dateTime;
  
  /// Optional prefix text (e.g., "Posted", "Updated")
  final String? prefix;
  
  /// Optional suffix text
  final String? suffix;
  
  /// Text style
  final TextStyle? style;
  
  /// Whether to auto-update the display for recent times
  final bool autoUpdate;
  
  /// Update interval for auto-update (in seconds)
  final int updateIntervalSeconds;
  
  /// Callback when tapped
  final VoidCallback? onTap;
  
  /// Whether to show icon before the timestamp
  final bool showIcon;
  
  /// Icon to display
  final IconData? icon;
  
  /// Icon size
  final double iconSize;

  const TimestampWidget({
    super.key,
    required this.dateTime,
    this.prefix,
    this.suffix,
    this.style,
    this.autoUpdate = true,
    this.updateIntervalSeconds = 60,
    this.onTap,
    this.showIcon = false,
    this.icon,
    this.iconSize = 14.0,
  });

  @override
  State<TimestampWidget> createState() => _TimestampWidgetState();
}

class _TimestampWidgetState extends State<TimestampWidget> {
  Timer? _timer;
  late String _displayText;
  late String _fullDateText;

  @override
  void initState() {
    super.initState();
    _updateDisplayText();
    _startAutoUpdate();
  }

  @override
  void didUpdateWidget(TimestampWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.dateTime != oldWidget.dateTime) {
      _updateDisplayText();
      _startAutoUpdate();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startAutoUpdate() {
    _timer?.cancel();
    
    if (widget.autoUpdate) {
      final difference = DateTime.now().difference(widget.dateTime);
      
      // Only auto-update if the time is recent (< 1 day)
      if (difference.inDays < 1) {
        _timer = Timer.periodic(
          Duration(seconds: widget.updateIntervalSeconds),
          (_) => setState(() => _updateDisplayText()),
        );
      }
    }
  }

  void _updateDisplayText() {
    final now = DateTime.now();
    final difference = now.difference(widget.dateTime);
    
    _displayText = _formatRelativeTime(difference);
    _fullDateText = _formatFullDate(widget.dateTime);
  }

  String _formatRelativeTime(Duration difference) {
    if (difference.inSeconds < 60) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday at ${DateFormat('h:mm a').format(widget.dateTime)}';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      // Show date with time for dates within the current year
      if (widget.dateTime.year == DateTime.now().year) {
        return DateFormat('d MMMM \'at\' h:mm a').format(widget.dateTime);
      } else {
        return DateFormat('d MMMM yyyy').format(widget.dateTime);
      }
    } else {
      return DateFormat('d MMMM yyyy').format(widget.dateTime);
    }
  }

  String _formatFullDate(DateTime dateTime) {
    return DateFormat('EEEE, MMMM d, yyyy \'at\' h:mm:ss a').format(dateTime);
  }

  void _showFullDate(BuildContext context) {
    if (widget.onTap != null) {
      widget.onTap!();
    } else {
      // Show tooltip with full date
      final overlay = Overlay.of(context);
      final renderBox = context.findRenderObject() as RenderBox;
      final offset = renderBox.localToGlobal(Offset.zero);
      
      late OverlayEntry overlayEntry;
      overlayEntry = OverlayEntry(
        builder: (context) => Positioned(
          top: offset.dy - 40,
          left: offset.dx,
          child: Material(
            color: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacings.sm,
                vertical: AppSpacings.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.greyDark,
                borderRadius: BorderRadius.circular(AppSpacings.radiusSm),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowDark,
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                _fullDateText,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: AppTextSizes.sizeXs,
                ),
              ),
            ),
          ),
        ),
      );
      
      overlay.insert(overlayEntry);
      
      // Remove overlay after 3 seconds
      Future.delayed(const Duration(seconds: 3), () {
        overlayEntry.remove();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = widget.style ?? 
        TextStyle(
          fontSize: AppTextSizes.sizeXs,
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w400,
        );

    final displayText = [
      if (widget.prefix != null) widget.prefix!,
      _displayText,
      if (widget.suffix != null) widget.suffix!,
    ].join(' ');

    return Semantics(
      label: 'Timestamp: $displayText, tap for full date',
      button: true,
      child: GestureDetector(
        onTap: () => _showFullDate(context),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.showIcon)
              Padding(
                padding: const EdgeInsets.only(right: AppSpacings.xxs),
                child: Icon(
                  widget.icon ?? Icons.access_time,
                  size: widget.iconSize,
                  color: textStyle.color,
                ),
              ),
            Flexible(
              child: Text(
                displayText,
                style: textStyle,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}