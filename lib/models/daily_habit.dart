import 'package:flutter/material.dart';

/// Calm green and beige color palette for LifeEcho.
class AppColors {
  static const Color background = Color(0xFFF7F5EE);
  static const Color card = Color(0xFFFFFFFF);
  static const Color softMint = Color(0xFFE4F1E8);
  static const Color primaryGreen = Color(0xFF145334);
  static const Color accentGreen = Color(0xFF2D8A5B);
  static const Color lightGreen = Color(0xFF83C7A3);
  static const Color warmBeige = Color(0xFFF0EDE3);
  static const Color textDark = Color(0xFF1E2D24);
  static const Color textMuted = Color(0xFF6B7B70);
  static const Color border = Color(0xFFE6E3D8);
}

/// Represents one day's recorded habits in LifeEcho.
class DailyHabit {
  const DailyHabit({
    required this.dayTitle,
    required this.sleepHours,
    required this.waterLiters,
    required this.activityMinutes,
    required this.mealsCount,
    required this.aqi,
  });

  final String dayTitle;
  final double sleepHours;
  final double waterLiters;
  final int activityMinutes;
  final int mealsCount;
  final int aqi;

  /// Echo Score from 0 to 100 based on daily habits and air quality.
  int get echoScore {
    final double sleepPart = (sleepHours / 8.0).clamp(0.0, 1.0) * 25.0;
    final double waterPart = (waterLiters / 2.0).clamp(0.0, 1.0) * 20.0;
    final double activityPart = (activityMinutes / 30.0).clamp(0.0, 1.0) * 20.0;
    final double mealsPart = (mealsCount / 3.0).clamp(0.0, 1.0) * 20.0;
    final double airPart = (1.0 - ((aqi - 30) / 170.0)).clamp(0.0, 1.0) * 15.0;
    return (sleepPart + waterPart + activityPart + mealsPart + airPart).round();
  }
}
