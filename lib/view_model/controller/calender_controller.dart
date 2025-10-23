import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarProvider extends ChangeNotifier {
  DateTime currentMonth = DateTime.now();
  List<DateTime> monthDays = [];
  int? selectedWeekday; // 1=Mon ... 7=Sun

  CalendarProvider() {
    _generateDays();
  }

  void _generateDays() {
    monthDays.clear();

    final firstDayOfMonth = DateTime(currentMonth.year, currentMonth.month, 1);
    final lastDayOfMonth = DateTime(currentMonth.year, currentMonth.month + 1, 0);
    final firstWeekday = firstDayOfMonth.weekday;

    // Add placeholders
    for (int i = 1; i < firstWeekday; i++) {
      monthDays.add(DateTime(0));
    }

    // Add actual month days
    for (int i = 1; i <= lastDayOfMonth.day; i++) {
      monthDays.add(DateTime(currentMonth.year, currentMonth.month, i));
    }

    notifyListeners();
  }

  void nextMonth() {
    currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
    _generateDays();
  }

  void prevMonth() {
    currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
    _generateDays();
  }

  void setSelectedWeekday(int weekday) {
    selectedWeekday = weekday;
    notifyListeners();
  }

  bool isHighlightedDay(DateTime day) {
    if (day.year == 0 || selectedWeekday == null) return false;
    return day.weekday == selectedWeekday;
  }

  /// 🔹 Get list of all available dates matching selected weekday
  List<DateTime> get availableDates {
    if (selectedWeekday == null) return [];
    return monthDays
        .where((d) => d.year != 0 && d.weekday == selectedWeekday)
        .toList();
  }

  String get formattedMonth => DateFormat('MMMM yyyy').format(currentMonth);
}
