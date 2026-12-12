import 'package:flutter/material.dart';

class TimeUtils {
  static bool isNightTime(DateTime time, TimeOfDay start, TimeOfDay end) {
    final int currentMinutes = time.hour * 60 + time.minute;
    final int startMinutes = start.hour * 60 + start.minute;
    final int endMinutes = end.hour * 60 + end.minute;

    if (startMinutes < endMinutes) {
      // e.g., 6:00 PM (18:00) to 11:00 PM (23:00)
      return currentMinutes >= startMinutes && currentMinutes <= endMinutes;
    } else {
      // e.g., 8:00 PM (20:00) to 6:00 AM (06:00) - wraps around midnight
      return currentMinutes >= startMinutes || currentMinutes <= endMinutes;
    }
  }
}
