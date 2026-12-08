import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/life_echo_models.dart';
import '../widgets/life_echo_header.dart';

/// Home screen showing Today at a glance and a CupertinoSlider to switch days.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.weeklyLogs,
    required this.selectedDayIndex,
    required this.goalRoutine,
    required this.onSelectDay,
    required this.onNavigateToTab,
  });

  final List<DailyLog> weeklyLogs;
  final int selectedDayIndex;
  final WeeklyRoutine goalRoutine;
  final ValueChanged<int> onSelectDay;
  final ValueChanged<int> onNavigateToTab;

  @override
  Widget build(BuildContext context) {
    final DailyLog today = weeklyLogs[selectedDayIndex];
    final int goalMatchPercent =
        ((today.echoScore / goalRoutine.projectedScore) * 100)
            .clamp(0, 100)
            .round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          LifeEchoHeader(
            echoScore: today.echoScore,
            goalRoutineName: goalRoutine.name,
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: selectedDayIndex > 0
                          ? () => onSelectDay(selectedDayIndex - 1)
                          : null,
                      icon: const Icon(Icons.chevron_left),
                    ),
                    Column(
                      children: [
                        Text(
                          today.dateLabel,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: LifeEchoColors.textDark,
                          ),
                        ),
                        Text(
                          'Score ${today.echoScore}/100',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: LifeEchoColors.primaryGreen,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: selectedDayIndex < weeklyLogs.length - 1
                          ? () => onSelectDay(selectedDayIndex + 1)
                          : null,
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: List.generate(weeklyLogs.length, (i) {
                    final bool active = i == selectedDayIndex;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => onSelectDay(i),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          height: 36,
                          decoration: BoxDecoration(
                            color: active
                                ? LifeEchoColors.primaryGreen
                                : LifeEchoColors.softMint,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: Text(
                              weeklyLogs[i].shortDay,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: active
                                    ? Colors.white
                                    : LifeEchoColors.primaryGreen,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Today at a glance',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: LifeEchoColors.textDark,
                ),
              ),
              Text(
                'Goal match: $goalMatchPercent%',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: LifeEchoColors.accentGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _GlanceCard(
                  icon: CupertinoIcons.drop,
                  iconBg: LifeEchoColors.softMint,
                  iconColor: LifeEchoColors.accentGreen,
                  title: 'Water',
                  value: '${_formatNum(today.waterLiters)} / ${_formatNum(goalRoutine.waterLiters)} L',
                  onTap: () => onNavigateToTab(1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GlanceCard(
                  icon: CupertinoIcons.moon_stars,
                  iconBg: LifeEchoColors.badgeOrangeBg,
                  iconColor: LifeEchoColors.badgeOrangeText,
                  title: 'Sleep',
                  value: '${_formatNum(today.sleepHours)} h',
                  onTap: () => onNavigateToTab(1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _GlanceCard(
                  icon: Icons.directions_run,
                  iconBg: LifeEchoColors.softMint,
                  iconColor: LifeEchoColors.primaryGreen,
                  title: 'Activity',
                  value: today.activityLabel,
                  onTap: () => onNavigateToTab(1),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _GlanceCard(
                  icon: CupertinoIcons.wind,
                  iconBg: LifeEchoColors.softMint,
                  iconColor: LifeEchoColors.accentGreen,
                  title: 'Air quality',
                  value: today.airQualityLabel,
                  badgeText: 'AQI ${today.aqi}',
                  isPoorBadge: today.aqi > 100,
                  onTap: () => onNavigateToTab(1),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatNum(double val) {
    return val == val.roundToDouble()
        ? val.toInt().toString()
        : val.toStringAsFixed(2).replaceFirst(RegExp(r'0$'), '');
  }
}

class _GlanceCard extends StatelessWidget {
  const _GlanceCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.value,
    required this.onTap,
    this.badgeText,
    this.isPoorBadge = false,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String value;
  final VoidCallback onTap;
  final String? badgeText;
  final bool isPoorBadge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: LifeEchoColors.cardSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: LifeEchoColors.divider),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: LifeEchoColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          value,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: LifeEchoColors.textDark,
                          ),
                        ),
                      ),
                      if (badgeText != null) ...[
                        const SizedBox(width: 5),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: isPoorBadge
                                ? LifeEchoColors.badgeOrangeBg
                                : LifeEchoColors.softMint,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            badgeText!,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: isPoorBadge
                                  ? LifeEchoColors.badgeOrangeText
                                  : LifeEchoColors.primaryGreen,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
