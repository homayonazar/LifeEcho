import 'package:flutter/material.dart';
import '../models/life_echo_models.dart';
import '../widgets/life_echo_header.dart';

/// Tab 4: Complete Weekly Chart, Averages, and 7-Day Habits Table.
class WeeklyOverviewScreen extends StatelessWidget {
  const WeeklyOverviewScreen({
    super.key,
    required this.weeklyLogs,
    required this.selectedDayIndex,
    required this.onSelectDay,
    required this.goalRoutine,
  });

  final List<DailyLog> weeklyLogs;
  final int selectedDayIndex;
  final ValueChanged<int> onSelectDay;
  final WeeklyRoutine goalRoutine;

  DailyLog _findBestDay() {
    DailyLog best = weeklyLogs.first;
    for (final log in weeklyLogs) {
      if (log.echoScore > best.echoScore) {
        best = log;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    final DailyLog selected = weeklyLogs[selectedDayIndex];
    final DailyLog best = _findBestDay();

    final double avgSleep =
        weeklyLogs.fold<double>(0, (s, l) => s + l.sleepHours) / weeklyLogs.length;
    final double avgWater =
        weeklyLogs.fold<double>(0, (s, l) => s + l.waterLiters) / weeklyLogs.length;
    final int avgActivity =
        (weeklyLogs.fold<int>(0, (s, l) => s + l.activityMinutes) / weeklyLogs.length)
            .round();
    final int avgScore =
        (weeklyLogs.fold<int>(0, (s, l) => s + l.echoScore) / weeklyLogs.length)
            .round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          LifeEchoHeader(
            echoScore: selected.echoScore,
            goalRoutineName: goalRoutine.name,
          ),
          const SizedBox(height: 16),
          const Text(
            'Your week in detail',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: LifeEchoColors.textDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Weekly chart, averages, and complete habit table.',
            style: TextStyle(fontSize: 14, color: LifeEchoColors.textMuted),
          ),
          const SizedBox(height: 14),
          // Complete Weekly Bar Chart
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Weekly Echo Score',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: LifeEchoColors.textDark,
                      ),
                    ),
                    Text(
                      '${selected.dateLabel} • ${selected.echoScore}/100',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: LifeEchoColors.accentGreen,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tap any day bar to inspect',
                  style: TextStyle(fontSize: 12, color: LifeEchoColors.textMuted),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 130,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(weeklyLogs.length, (index) {
                      final DailyLog log = weeklyLogs[index];
                      final bool isSelected = index == selectedDayIndex;
                      final double barHeight = (log.echoScore / 100.0) * 84.0;

                      return GestureDetector(
                        onTap: () => onSelectDay(index),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '${log.echoScore}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight:
                                    isSelected ? FontWeight.bold : FontWeight.normal,
                                color: isSelected
                                    ? LifeEchoColors.primaryGreen
                                    : LifeEchoColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 350),
                              width: 28,
                              height: barHeight.clamp(16.0, 84.0),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? LifeEchoColors.primaryGreen
                                    : LifeEchoColors.chartLightGreen,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              log.shortDay,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight:
                                    isSelected ? FontWeight.bold : FontWeight.w500,
                                color: isSelected
                                    ? LifeEchoColors.primaryGreen
                                    : LifeEchoColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Weekly & Monthly Averages
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Weekly averages',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: LifeEchoColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _AvgChip(label: 'Sleep', value: '${avgSleep.toStringAsFixed(1)} h'),
                    _AvgChip(label: 'Water', value: '${avgWater.toStringAsFixed(1)} L'),
                    _AvgChip(label: 'Activity', value: '$avgActivity m'),
                    _AvgChip(label: 'Score', value: '$avgScore'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Complete 7-Day Habits Table
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Complete weekly table',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: LifeEchoColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text('Day',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: LifeEchoColors.textMuted)),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Sleep',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: LifeEchoColors.textMuted)),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Water',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: LifeEchoColors.textMuted)),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Act',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: LifeEchoColors.textMuted)),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Meals',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: LifeEchoColors.textMuted)),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text('Score',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: LifeEchoColors.textMuted)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ...List.generate(weeklyLogs.length, (index) {
                  final DailyLog log = weeklyLogs[index];
                  final bool isSelected = index == selectedDayIndex;
                  final bool isBest = log.dateLabel == best.dateLabel;
                  final String dayShortName = log.dateLabel.split(',').first;

                  return GestureDetector(
                    onTap: () => onSelectDay(index),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? LifeEchoColors.softMint
                            : LifeEchoColors.warmBeige,
                        borderRadius: BorderRadius.circular(10),
                        border: isSelected
                            ? Border.all(color: LifeEchoColors.primaryGreen)
                            : null,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Text(
                              isBest ? '$dayShortName ★' : dayShortName,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight:
                                    isSelected || isBest ? FontWeight.bold : FontWeight.w500,
                                color: isBest
                                    ? LifeEchoColors.primaryGreen
                                    : LifeEchoColors.textDark,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '${_formatNum(log.sleepHours)}h',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '${_formatNum(log.waterLiters)}L',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '${log.activityMinutes}m',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '${log.balancedMealsCount}/3',
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 11),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '${log.echoScore}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: LifeEchoColors.primaryGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatNum(double val) {
    return val == val.roundToDouble() ? val.toInt().toString() : val.toStringAsFixed(1);
  }
}

class _AvgChip extends StatelessWidget {
  const _AvgChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
      decoration: BoxDecoration(
        color: LifeEchoColors.warmBeige,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: LifeEchoColors.textMuted)),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: LifeEchoColors.primaryGreen,
            ),
          ),
        ],
      ),
    );
  }
}
