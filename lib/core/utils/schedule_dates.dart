import 'package:flutter/material.dart';

abstract class ScheduleDates {
  ScheduleDates._();

  static DateTime weekStart(DateTime date) {
    final day = DateUtils.dateOnly(date);
    return DateUtils.addDaysToDate(day, -(day.weekday - DateTime.monday));
  }

  static DateTime weekEnd(DateTime date) =>
      DateUtils.addDaysToDate(weekStart(date), 6);
}