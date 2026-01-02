import 'package:flutter/material.dart';

/// Utility class for formatting time without requiring BuildContext
class TimeFormatter {
  /// Format TimeOfDay to 12-hour format string (e.g., "7:00 AM")
  static String format12Hour(TimeOfDay time) {
    final hour =
        time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour);
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  /// Format TimeOfDay to 24-hour format string (e.g., "19:00")
  static String format24Hour(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
