import 'package:flutter/material.dart';

class DayNightSplit {
  final int dayMinutes;
  final int nightMinutes;

  const DayNightSplit({
    required this.dayMinutes,
    required this.nightMinutes,
  });

  int get totalMinutes => dayMinutes + nightMinutes;
}

class TimeUtils {
  /// Returns true if [time] falls within the configured night window `[start, end)`.
  static bool isNightTime(DateTime time, TimeOfDay start, TimeOfDay end) {
    final int currentMinutes = time.hour * 60 + time.minute;
    final int startMinutes = start.hour * 60 + start.minute;
    final int endMinutes = end.hour * 60 + end.minute;

    if (startMinutes == endMinutes) {
      return false;
    } else if (startMinutes < endMinutes) {
      // e.g., 6:00 PM (18:00) to 11:00 PM (23:00)
      return currentMinutes >= startMinutes && currentMinutes < endMinutes;
    } else {
      // e.g., 8:00 PM (20:00) to 6:00 AM (06:00) - wraps around midnight
      return currentMinutes >= startMinutes || currentMinutes < endMinutes;
    }
  }

  /// Automatically splits a drive spanning `[startTime, endTime]` into exact
  /// Day vs. Night minutes across dusk, dawn, or midnight boundaries.
  ///
  /// When [activeTotalMinutes] is provided (for example, after subtracting pause
  /// time), the day/night ratio is preserved so `dayMinutes + nightMinutes == activeTotalMinutes`.
  static DayNightSplit splitDayNightMinutes({
    required DateTime startTime,
    required DateTime endTime,
    required TimeOfDay nightStart,
    required TimeOfDay nightEnd,
    int? activeTotalMinutes,
  }) {
    final rawTotal = endTime.difference(startTime).inMinutes;
    final targetTotal = activeTotalMinutes ?? rawTotal;

    if (targetTotal <= 0) {
      return const DayNightSplit(dayMinutes: 0, nightMinutes: 0);
    }

    if (rawTotal <= 0) {
      final isNight = isNightTime(startTime, nightStart, nightEnd);
      return DayNightSplit(
        dayMinutes: isNight ? 0 : targetTotal,
        nightMinutes: isNight ? targetTotal : 0,
      );
    }

    int rawNight = 0;
    for (int i = 0; i < rawTotal; i++) {
      final sample = startTime.add(Duration(minutes: i));
      if (isNightTime(sample, nightStart, nightEnd)) {
        rawNight++;
      }
    }

    if (targetTotal == rawTotal) {
      return DayNightSplit(
        dayMinutes: rawTotal - rawNight,
        nightMinutes: rawNight,
      );
    }

    final scaledNight = ((rawNight * targetTotal) / rawTotal)
        .round()
        .clamp(0, targetTotal);
    return DayNightSplit(
      dayMinutes: targetTotal - scaledNight,
      nightMinutes: scaledNight,
    );
  }

  static String formatDuration(int totalMinutes) {
    if (totalMinutes < 60) return '${totalMinutes}m';
    final hours = totalMinutes ~/ 60;
    final mins = totalMinutes % 60;
    if (mins == 0) return '${hours}h';
    return '${hours}h ${mins}m';
  }
}
