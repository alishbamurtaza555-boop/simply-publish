import 'package:flutter/material.dart';

const List<String> kMonthsShort = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

const List<String> kMonthsFull = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

const List<String> kWeekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

String two(int n) => n.toString().padLeft(2, '0');

/// "6:00 PM"
String timeFull(TimeOfDay t) {
  final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
  return '$h:${two(t.minute)} ${t.period == DayPeriod.am ? 'AM' : 'PM'}';
}

/// "6 PM" (minutes only when non-zero)
String timeShort(TimeOfDay t) {
  final h = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
  final m = t.minute == 0 ? '' : ':${two(t.minute)}';
  return '$h$m ${t.period == DayPeriod.am ? 'AM' : 'PM'}';
}

/// "03 Dec · 6:00 PM"
String formatSchedule(DateTime d, TimeOfDay t) =>
    '${two(d.day)} ${kMonthsShort[d.month - 1]} · ${timeFull(t)}';
