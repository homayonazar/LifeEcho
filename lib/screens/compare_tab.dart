import 'package:flutter/material.dart';
import '../models/daily_habit.dart';

/// Tab 2: Compares saved days in a simple bar chart and comparison table.
class CompareTab extends StatefulWidget {
  const CompareTab({super.key, required this.days});

  final List<DailyHabit> days;

  @override
  State<CompareTab> createState() => _CompareTabState();
}

class _CompareTabState extends State<CompareTab> {
  int _selectedIndex = 0;

  DailyHabit _findBestDay() {
    DailyHabit best = widget.days.first;
    for (final day in widget.days) {
      if (day.echoScore > best.echoScore) {
        best = day;
      }
    }
    return best;
  }

  @override
  Widget build(BuildContext context) {
    if (widget.days.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          title: const Text(
            'LifeEcho • Compare',
            style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
          ),
        ),
        body: const Center(
          child: Text(
            'Add at least one day in the Log tab to compare.',
            style: TextStyle(fontSize: 15, color: AppColors.textMuted),
          ),
        ),
      );
    }

    final int safeIndex = _selectedIndex.clamp(0, widget.days.length - 1);
    final DailyHabit selected = widget.days[safeIndex];
    final DailyHabit best = _findBestDay();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Row(
          children: [
            Icon(Icons.bar_chart, color: AppColors.primaryGreen),
            SizedBox(width: 8),
            Text(
              'LifeEcho • Compare',
              style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Simple Bar Chart using AnimatedContainer
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Echo Score by Day',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Tap a bar to compare it with your Best Day',
                  style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 130,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(widget.days.length, (i) {
                      final DailyHabit day = widget.days[i];
                      final bool isSelected = i == safeIndex;
                      final double barHeight = (day.echoScore / 100.0) * 85.0;

                      return GestureDetector(
                        onTap: () => setState(() => _selectedIndex = i),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '${day.echoScore}',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textMuted,
                              ),
                            ),
                            const SizedBox(height: 4),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: 28,
                              height: barHeight.clamp(14.0, 85.0),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryGreen
                                    : AppColors.lightGreen,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              day.dayTitle,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                color: isSelected
                                    ? AppColors.primaryGreen
                                    : AppColors.textMuted,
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
          const SizedBox(height: 16),
          // Comparison Table
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Comparison Table',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Expanded(
                      flex: 4,
                      child: Text('Habit',
                          style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        selected.dayTitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: Text(
                        'Best (${best.dayTitle})',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _CompareRow(
                  label: 'Sleep',
                  left: '${selected.sleepHours.toStringAsFixed(1)} h',
                  right: '${best.sleepHours.toStringAsFixed(1)} h',
                ),
                _CompareRow(
                  label: 'Water',
                  left: '${selected.waterLiters.toStringAsFixed(2)} L',
                  right: '${best.waterLiters.toStringAsFixed(2)} L',
                ),
                _CompareRow(
                  label: 'Activity',
                  left: '${selected.activityMinutes} min',
                  right: '${best.activityMinutes} min',
                ),
                _CompareRow(
                  label: 'Meals',
                  left: '${selected.mealsCount} / 3',
                  right: '${best.mealsCount} / 3',
                ),
                _CompareRow(
                  label: 'Air AQI',
                  left: '${selected.aqi}',
                  right: '${best.aqi}',
                ),
                _CompareRow(
                  label: 'Echo Score',
                  left: '${selected.echoScore}',
                  right: '${best.echoScore}',
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Simple Best Day Suggestion
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.softMint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              selected.dayTitle == best.dayTitle
                  ? '${selected.dayTitle} is your Best Day with Echo Score ${best.echoScore}/100!'
                  : 'Best Day is ${best.dayTitle} (${best.echoScore}/100). Try matching its ${best.sleepHours.toStringAsFixed(1)}h sleep and ${best.waterLiters.toStringAsFixed(2)}L water.',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.label,
    required this.left,
    required this.right,
  });

  final String label;
  final String left;
  final String right;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: AppColors.textDark),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.warmBeige,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                left,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.softMint,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                right,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
