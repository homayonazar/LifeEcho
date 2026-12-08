import 'package:flutter/material.dart';

/// Calm green and beige color palette matching the LifeEcho design.
class LifeEchoColors {
  static const Color background = Color(0xFFF7F5EE);
  static const Color cardSurface = Color(0xFFFFFFFF);
  static const Color softMint = Color(0xFFE4F1E8);
  static const Color softMintBorder = Color(0xFFC8E2D0);
  static const Color primaryGreen = Color(0xFF145334);
  static const Color accentGreen = Color(0xFF2D8A5B);
  static const Color chartLightGreen = Color(0xFF83C7A3);
  static const Color warmBeige = Color(0xFFF0EDE3);
  static const Color badgeOrangeBg = Color(0xFFFBE9D7);
  static const Color badgeOrangeText = Color(0xFFB35C1E);
  static const Color textDark = Color(0xFF1E2D24);
  static const Color textMuted = Color(0xFF6B7B70);
  static const Color divider = Color(0xFFE6E3D8);
}

/// Represents a single day's recorded habits and environmental exposure.
class DailyLog {
  const DailyLog({
    required this.dateLabel,
    required this.shortDay,
    required this.waterLiters,
    required this.sleepHours,
    required this.hasBreakfast,
    required this.hasLunch,
    required this.hasDinner,
    required this.activityMinutes,
    required this.activityLabel,
    required this.aqi,
    required this.pollutedMinutes,
  });

  final String dateLabel;
  final String shortDay;
  final double waterLiters;
  final double sleepHours;
  final bool hasBreakfast;
  final bool hasLunch;
  final bool hasDinner;
  final int activityMinutes;
  final String activityLabel;
  final int aqi;
  final int pollutedMinutes;

  int get balancedMealsCount {
    int count = 0;
    if (hasBreakfast) count++;
    if (hasLunch) count++;
    if (hasDinner) count++;
    return count;
  }

  String get airQualityLabel {
    if (aqi <= 50) return 'Good';
    if (aqi <= 100) return 'Moderate';
    return 'Poor';
  }

  /// Calculates an Echo Score from 0 to 100 based on daily habits and environment.
  int get echoScore {
    final double sleepScore = (sleepHours / 8.0).clamp(0.0, 1.0) * 25.0;
    final double waterScore = (waterLiters / 2.0).clamp(0.0, 1.0) * 20.0;
    final double mealScore = (balancedMealsCount / 3.0) * 20.0;
    final double activityScore = (activityMinutes / 30.0).clamp(0.0, 1.0) * 20.0;
    final double envScore = (1.0 - (pollutedMinutes / 120.0)).clamp(0.0, 1.0) * 15.0;
    return (sleepScore + waterScore + mealScore + activityScore + envScore).round();
  }

  DailyLog copyWith({
    String? dateLabel,
    String? shortDay,
    double? waterLiters,
    double? sleepHours,
    bool? hasBreakfast,
    bool? hasLunch,
    bool? hasDinner,
    int? activityMinutes,
    String? activityLabel,
    int? aqi,
    int? pollutedMinutes,
  }) {
    return DailyLog(
      dateLabel: dateLabel ?? this.dateLabel,
      shortDay: shortDay ?? this.shortDay,
      waterLiters: waterLiters ?? this.waterLiters,
      sleepHours: sleepHours ?? this.sleepHours,
      hasBreakfast: hasBreakfast ?? this.hasBreakfast,
      hasLunch: hasLunch ?? this.hasLunch,
      hasDinner: hasDinner ?? this.hasDinner,
      activityMinutes: activityMinutes ?? this.activityMinutes,
      activityLabel: activityLabel ?? this.activityLabel,
      aqi: aqi ?? this.aqi,
      pollutedMinutes: pollutedMinutes ?? this.pollutedMinutes,
    );
  }
}

/// Represents a weekly routine for the Future Impact Simulator and Goal Routine.
class WeeklyRoutine {
  const WeeklyRoutine({
    required this.name,
    required this.subtitle,
    required this.sleepHours,
    required this.waterLiters,
    required this.mealsLabel,
    required this.balancedMealsPerDay,
    required this.activityMinutes,
    required this.pollutedMinutes,
  });

  final String name;
  final String subtitle;
  final double sleepHours;
  final double waterLiters;
  final String mealsLabel;
  final int balancedMealsPerDay;
  final int activityMinutes;
  final int pollutedMinutes;

  int get projectedScore {
    final double sleepScore = (sleepHours / 8.0).clamp(0.0, 1.0) * 25.0;
    final double waterScore = (waterLiters / 2.0).clamp(0.0, 1.0) * 20.0;
    final double mealScore = (balancedMealsPerDay / 3.0) * 20.0;
    final double activityScore = (activityMinutes / 30.0).clamp(0.0, 1.0) * 20.0;
    final double envScore = (1.0 - (pollutedMinutes / 120.0)).clamp(0.0, 1.0) * 15.0;
    return (sleepScore + waterScore + mealScore + activityScore + envScore).round();
  }

  WeeklyRoutine copyWith({
    String? name,
    String? subtitle,
    double? sleepHours,
    double? waterLiters,
    String? mealsLabel,
    int? balancedMealsPerDay,
    int? activityMinutes,
    int? pollutedMinutes,
  }) {
    return WeeklyRoutine(
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      sleepHours: sleepHours ?? this.sleepHours,
      waterLiters: waterLiters ?? this.waterLiters,
      mealsLabel: mealsLabel ?? this.mealsLabel,
      balancedMealsPerDay: balancedMealsPerDay ?? this.balancedMealsPerDay,
      activityMinutes: activityMinutes ?? this.activityMinutes,
      pollutedMinutes: pollutedMinutes ?? this.pollutedMinutes,
    );
  }
}

/// Initial sample week matching the LifeEcho project description and UI.
List<DailyLog> createInitialWeeklyLogs() {
  return [
    const DailyLog(
      dateLabel: 'Monday, Nov 9',
      shortDay: 'Mon',
      waterLiters: 2.0,
      sleepHours: 8.0,
      hasBreakfast: true,
      hasLunch: true,
      hasDinner: true,
      activityMinutes: 30,
      activityLabel: '30 min walk',
      aqi: 48,
      pollutedMinutes: 30,
    ),
    const DailyLog(
      dateLabel: 'Tuesday, Nov 10',
      shortDay: 'Tue',
      waterLiters: 2.0,
      sleepHours: 8.0,
      hasBreakfast: true,
      hasLunch: true,
      hasDinner: false,
      activityMinutes: 25,
      activityLabel: '25 min walk',
      aqi: 65,
      pollutedMinutes: 40,
    ),
    const DailyLog(
      dateLabel: 'Wednesday, Nov 11',
      shortDay: 'Wed',
      waterLiters: 1.25,
      sleepHours: 6.5,
      hasBreakfast: true,
      hasLunch: false,
      hasDinner: true,
      activityMinutes: 15,
      activityLabel: '15 min stretch',
      aqi: 92,
      pollutedMinutes: 60,
    ),
    const DailyLog(
      dateLabel: 'Thursday, Nov 12',
      shortDay: 'Thu',
      waterLiters: 1.5,
      sleepHours: 7.0,
      hasBreakfast: true,
      hasLunch: true,
      hasDinner: false,
      activityMinutes: 25,
      activityLabel: '25 min jog',
      aqi: 68,
      pollutedMinutes: 40,
    ),
    const DailyLog(
      dateLabel: 'Friday, Nov 13',
      shortDay: 'Fri',
      waterLiters: 1.5,
      sleepHours: 7.0,
      hasBreakfast: true,
      hasLunch: true,
      hasDinner: false,
      activityMinutes: 25,
      activityLabel: '25 min jog',
      aqi: 68,
      pollutedMinutes: 40,
    ),
    const DailyLog(
      dateLabel: 'Saturday, Nov 14',
      shortDay: 'Sat',
      waterLiters: 2.0,
      sleepHours: 8.0,
      hasBreakfast: true,
      hasLunch: true,
      hasDinner: true,
      activityMinutes: 35,
      activityLabel: '35 min cycling',
      aqi: 42,
      pollutedMinutes: 20,
    ),
    const DailyLog(
      dateLabel: 'Today, Sunday Nov 15',
      shortDay: 'Today',
      waterLiters: 1.0,
      sleepHours: 6.0,
      hasBreakfast: true,
      hasLunch: true,
      hasDinner: false,
      activityMinutes: 10,
      activityLabel: '10 min walk',
      aqi: 125,
      pollutedMinutes: 90,
    ),
  ];
}
