import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  // Date formats
  static final DateFormat _fullDate = DateFormat('EEEE, MMMM d, yyyy');
  static final DateFormat _shortDate = DateFormat('MMM d, yyyy');
  static final DateFormat _monthDay = DateFormat('MMM d');
  static final DateFormat _monthYear = DateFormat('MMMM yyyy');
  static final DateFormat _yearOnly = DateFormat('yyyy');
  static final DateFormat _dayMonth = DateFormat('d MMM');
  static final DateFormat _dayMonthYear = DateFormat('d MMM yyyy');
  
  // Time formats
  static final DateFormat _time12Hour = DateFormat('h:mm a');
  static final DateFormat _time24Hour = DateFormat('HH:mm');
  static final DateFormat _timeWithSeconds = DateFormat('HH:mm:ss');
  
  // Combined formats
  static final DateFormat _dateTime12Hour = DateFormat('MMM d, yyyy • h:mm a');
  static final DateFormat _dateTime24Hour = DateFormat('MMM d, yyyy • HH:mm');
  static final DateFormat _fullDateTime = DateFormat('EEEE, MMMM d, yyyy • h:mm a');
  
  // Format methods
  static String fullDate(DateTime date) => _fullDate.format(date);
  static String shortDate(DateTime date) => _shortDate.format(date);
  static String monthDay(DateTime date) => _monthDay.format(date);
  static String monthYear(DateTime date) => _monthYear.format(date);
  static String yearOnly(DateTime date) => _yearOnly.format(date);
  static String dayMonth(DateTime date) => _dayMonth.format(date);
  static String dayMonthYear(DateTime date) => _dayMonthYear.format(date);
  
  static String time12Hour(DateTime time) => _time12Hour.format(time);
  static String time24Hour(DateTime time) => _time24Hour.format(time);
  static String timeWithSeconds(DateTime time) => _timeWithSeconds.format(time);
  
  static String dateTime12Hour(DateTime dateTime) => _dateTime12Hour.format(dateTime);
  static String dateTime24Hour(DateTime dateTime) => _dateTime24Hour.format(dateTime);
  static String fullDateTime(DateTime dateTime) => _fullDateTime.format(dateTime);
  
  // Relative time formatting
  static String relative(DateTime dateTime, {DateTime? relativeTo}) {
    final now = relativeTo ?? DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.isNegative) {
      return _formatFuture(difference.abs());
    } else {
      return _formatPast(difference);
    }
  }
  
  static String _formatPast(Duration difference) {
    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return '$days ${days == 1 ? 'day' : 'days'} ago';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return '$months ${months == 1 ? 'month' : 'months'} ago';
    } else {
      final years = (difference.inDays / 365).floor();
      return '$years ${years == 1 ? 'year' : 'years'} ago';
    }
  }
  
  static String _formatFuture(Duration difference) {
    if (difference.inSeconds < 60) {
      return 'In a moment';
    } else if (difference.inMinutes < 60) {
      final minutes = difference.inMinutes;
      return 'In $minutes ${minutes == 1 ? 'minute' : 'minutes'}';
    } else if (difference.inHours < 24) {
      final hours = difference.inHours;
      return 'In $hours ${hours == 1 ? 'hour' : 'hours'}';
    } else if (difference.inDays < 7) {
      final days = difference.inDays;
      return 'In $days ${days == 1 ? 'day' : 'days'}';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return 'In $weeks ${weeks == 1 ? 'week' : 'weeks'}';
    } else if (difference.inDays < 365) {
      final months = (difference.inDays / 30).floor();
      return 'In $months ${months == 1 ? 'month' : 'months'}';
    } else {
      final years = (difference.inDays / 365).floor();
      return 'In $years ${years == 1 ? 'year' : 'years'}';
    }
  }
  
  // Parse string to DateTime
  static DateTime? parse(String dateString, {String? format}) {
    try {
      if (format != null) {
        return DateFormat(format).parse(dateString);
      }
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }
  
  // Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && 
           date.month == now.month && 
           date.day == now.day;
  }
  
  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return date.year == yesterday.year && 
           date.month == yesterday.month && 
           date.day == yesterday.day;
  }
  
  // Check if date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return date.year == tomorrow.year && 
           date.month == tomorrow.month && 
           date.day == tomorrow.day;
  }
  
  // Get readable date
  static String readable(DateTime date) {
    if (isToday(date)) {
      return 'Today';
    } else if (isYesterday(date)) {
      return 'Yesterday';
    } else if (isTomorrow(date)) {
      return 'Tomorrow';
    } else {
      return shortDate(date);
    }
  }
  
  // Get greeting based on time
  static String greeting([DateTime? dateTime]) {
    final hour = (dateTime ?? DateTime.now()).hour;
    
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }
}