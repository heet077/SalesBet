import 'package:intl/intl.dart';

class DateFormatter {
  // Format date as "Dec 6, 2025"
  static String formatDate(DateTime date) {
    return DateFormat('MMM d, y').format(date);
  }

  // Format date and time as "Dec 6, 2025 5:30 PM"
  static String formatDateTime(DateTime date) {
    return DateFormat('MMM d, y h:mm a').format(date);
  }

  // Format time as "5:30 PM"
  static String formatTime(DateTime date) {
    return DateFormat('h:mm a').format(date);
  }

  // Format relative time (e.g., "2 hours ago", "Just now")
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return formatDate(date);
    }
  }

  // Format countdown (e.g., "2h 30m", "3d 5h")
  static String formatCountdown(DateTime targetDate) {
    final now = DateTime.now();
    final difference = targetDate.difference(now);

    if (difference.isNegative) {
      return 'Ended';
    }

    if (difference.inDays > 0) {
      final hours = difference.inHours % 24;
      return '${difference.inDays}d ${hours}h';
    } else if (difference.inHours > 0) {
      final minutes = difference.inMinutes % 60;
      return '${difference.inHours}h ${minutes}m';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return '${difference.inSeconds}s';
    }
  }

  // Format number with commas (e.g., 1000 -> "1,000")
  static String formatNumber(int number) {
    return NumberFormat('#,###').format(number);
  }

  // Format currency (e.g., 1000 -> "$1,000")
  static String formatCredits(int credits) {
    return NumberFormat('#,###').format(credits);
  }
}
