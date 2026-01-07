import 'package:flutter/material.dart';

class TimeUtils {

  static String formatTimeOfDay(TimeOfDay time, {BuildContext? context}) {
    if (context != null) {
      return time.format(context);
    } else {
      final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
      final minute = time.minute.toString().padLeft(2, '0');
      final period = time.period == DayPeriod.am ? 'AM' : 'PM';
      return '$hour:$minute $period';
    }
  }


  static String formatDateTime(DateTime dt, {bool showSeconds = false}) {
    final hour = dt.hour > 12 ? dt.hour - 12 : dt.hour == 0 ? 12 : dt.hour;
    final minute = dt.minute.toString().padLeft(2, '0');
    final second = dt.second.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';

    if (showSeconds) {
      return '$hour:$minute:$second $period';
    }
    return '$hour:$minute $period';
  }


  static DateTime timeOfDayToDateTime(TimeOfDay time) {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day, time.hour, time.minute);
  }


  static List<String> formatRepeatDays(List<int> days) {
    const weekdays = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
    return days.map((d) => weekdays[d % 7]).toList();
  }

  static bool isTimeInFuture(DateTime time) {
    return time.isAfter(DateTime.now());
  }

  static DateTime addMinutes(DateTime time, int minutes) {
    return time.add(Duration(minutes: minutes));
  }
}
