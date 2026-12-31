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

  /// Rounds [minutes] up to the nearest quarter-hour (15-minute) increment.
  ///
  /// When [minimumQuarter] is true, values `<= 0` round up to `15` minutes.
  static int roundUpToQuarterHourMinutes(
    int minutes, {
    bool minimumQuarter = false,
  }) {
    if (minutes <= 0) {
      return minimumQuarter ? 15 : 0;
    }
    return ((minutes + 14) ~/ 15) * 15;
  }

  /// Rounds [actualMinutes] up to the nearest 1/4 hour first, then allocates
  /// 15-minute blocks proportionally to Day and Night based on `[startTime, endTime]`.
  static DayNightSplit splitDayNightQuarterHours({
    required DateTime startTime,
    required DateTime endTime,
    required TimeOfDay nightStart,
    required TimeOfDay nightEnd,
    required int actualMinutes,
    bool minimumQuarter = true,
  }) {
    final roundedTotal = roundUpToQuarterHourMinutes(
      actualMinutes,
      minimumQuarter: minimumQuarter,
    );
    if (roundedTotal <= 0) {
      return const DayNightSplit(dayMinutes: 0, nightMinutes: 0);
    }

    final totalQuarters = roundedTotal ~/ 15;
    final raw = splitDayNightMinutes(
      startTime: startTime,
      endTime: endTime,
      nightStart: nightStart,
      nightEnd: nightEnd,
    );
    final double nightRatio = raw.totalMinutes > 0
        ? raw.nightMinutes / raw.totalMinutes
        : (isNightTime(startTime, nightStart, nightEnd) ? 1.0 : 0.0);
    final nightQuarters =
        (nightRatio * totalQuarters).round().clamp(0, totalQuarters);
    final dayQuarters = totalQuarters - nightQuarters;
    return DayNightSplit(
      dayMinutes: dayQuarters * 15,
      nightMinutes: nightQuarters * 15,
    );
  }

  /// Rounds a legacy non-15-minute Day/Night split up to quarter-hour blocks.
  /// Returns existing values unchanged when both are already multiples of 15.
  static DayNightSplit roundLegacySplitToQuarterHours({
    required int dayMinutes,
    required int nightMinutes,
  }) {
    final d = dayMinutes < 0 ? 0 : dayMinutes;
    final n = nightMinutes < 0 ? 0 : nightMinutes;
    if (d == 0 && n == 0) {
      return const DayNightSplit(dayMinutes: 0, nightMinutes: 0);
    }
    if (d % 15 == 0 && n % 15 == 0) {
      return DayNightSplit(dayMinutes: d, nightMinutes: n);
    }
    final total = d + n;
    final roundedTotal = roundUpToQuarterHourMinutes(total);
    final totalQuarters = roundedTotal ~/ 15;
    final nightQuarters =
        ((n / total) * totalQuarters).round().clamp(0, totalQuarters);
    return DayNightSplit(
      dayMinutes: (totalQuarters - nightQuarters) * 15,
      nightMinutes: nightQuarters * 15,
    );
  }

  /// Formats an hours value with up to 2 decimal places, trimming trailing zeros
  /// and normalizing negative zero to `"0"`.
  static String formatHoursNumber(double hours) {
    final normalized = hours.abs() < 0.005 ? 0.0 : hours;
    final fixed = normalized.toStringAsFixed(2);
    final trimmed = fixed
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
    return trimmed.isEmpty ? '0' : trimmed;
  }

  static String formatDecimalHours(int totalMinutes) {
    return formatHoursNumber(totalMinutes / 60.0);
  }

  static String formatDuration(int totalMinutes) {
    return '${formatDecimalHours(totalMinutes)}h';
  }

  /// Formats a duration as clean ASCII quarter-hour fractions for PDF export
  /// (e.g., `0`, `1/4`, `1/2`, `3/4`, `1`, `1 1/4`).
  static String formatQuarterHourFraction(int totalMinutes) {
    if (totalMinutes <= 0) return '0';
    final rounded = roundUpToQuarterHourMinutes(totalMinutes);
    final quarters = rounded ~/ 15;
    final whole = quarters ~/ 4;
    final rem = quarters % 4;
    final frac = switch (rem) {
      1 => '1/4',
      2 => '1/2',
      3 => '3/4',
      _ => '',
    };
    if (rem == 0) return '$whole';
    if (whole == 0) return frac;
    return '$whole $frac';
  }
}
