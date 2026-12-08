import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/life_echo_models.dart';
import '../widgets/life_echo_header.dart';

/// Tab 3: Compares the selected day (A) against the Goal routine (B) and shows effort needed per habit.
class SimulatorScreen extends StatefulWidget {
  const SimulatorScreen({
    super.key,
    required this.weeklyLogs,
    required this.selectedDayIndex,
    required this.onSelectDay,
    required this.echoScore,
    required this.routineA,
    required this.routineB,
    required this.goalRoutineName,
    required this.onUpdateRoutineB,
    required this.onSetGoalRoutine,
  });

  final List<DailyLog> weeklyLogs;
  final int selectedDayIndex;
  final ValueChanged<int> onSelectDay;
  final int echoScore;
  final WeeklyRoutine routineA;
  final WeeklyRoutine routineB;
  final String goalRoutineName;
  final ValueChanged<WeeklyRoutine> onUpdateRoutineB;
  final ValueChanged<WeeklyRoutine> onSetGoalRoutine;

  @override
  State<SimulatorScreen> createState() => _SimulatorScreenState();
}

class _SimulatorScreenState extends State<SimulatorScreen> {
  bool _showGoalEditor = false;
  bool _goalSaved = false;
  final List<bool> _selectedChanges = [true, false, false];
  bool _tomorrowGoalsConfirmed = false;

  DailyLog _findBestDay() {
    DailyLog best = widget.weeklyLogs.first;
    for (final log in widget.weeklyLogs) {
      if (log.echoScore > best.echoScore) {
        best = log;
      }
    }
    return best;
  }

  List<String> _buildSmartSuggestions(DailyLog current, DailyLog best) {
    final List<String> tips = [];
    if (current.sleepHours < best.sleepHours) {
      tips.add('Go to bed 20 minutes earlier tonight');
    } else {
      tips.add('Keep your steady sleep schedule');
    }
    if (current.activityMinutes < best.activityMinutes) {
      tips.add('Add a 20 min brisk walk in cleaner air');
    } else {
      tips.add('Maintain your daily movement streak');
    }
    if (current.waterLiters < best.waterLiters || current.balancedMealsCount < 3) {
      tips.add('Keep water nearby and plan balanced meals');
    } else {
      tips.add('Stay hydrated and keep balanced meals');
    }
    return tips;
  }

  @override
  Widget build(BuildContext context) {
    final DailyLog current = widget.weeklyLogs[widget.selectedDayIndex];
    final DailyLog best = _findBestDay();
    final List<String> suggestions = _buildSmartSuggestions(current, best);
    final WeeklyRoutine a = widget.routineA;
    final WeeklyRoutine b = widget.routineB;
    final int scoreGap = (b.projectedScore - current.echoScore).clamp(0, 100);
    final int goalMatchPercent =
        ((current.echoScore / b.projectedScore) * 100).clamp(0, 100).round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          LifeEchoHeader(
            echoScore: current.echoScore,
            goalRoutineName: widget.goalRoutineName,
          ),
          const SizedBox(height: 16),
          const Text(
            'Selected Day vs Goal',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: LifeEchoColors.textDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Compare your chosen day (A) with your ideal Goal (B).',
            style: TextStyle(fontSize: 14, color: LifeEchoColors.textMuted),
          ),
          const SizedBox(height: 12),
          // Date switcher for Column A (defaults to Today) + Edit Goal button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: widget.selectedDayIndex > 0
                      ? () => widget.onSelectDay(widget.selectedDayIndex - 1)
                      : null,
                  icon: const Icon(Icons.chevron_left),
                ),
                Column(
                  children: [
                    Text(
                      'A: ${current.dateLabel}',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: LifeEchoColors.textDark,
                      ),
                    ),
                    Text(
                      'Score: ${current.echoScore}/100',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: LifeEchoColors.primaryGreen,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: widget.selectedDayIndex < widget.weeklyLogs.length - 1
                      ? () => widget.onSelectDay(widget.selectedDayIndex + 1)
                      : null,
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () => setState(() => _showGoalEditor = !_showGoalEditor),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: LifeEchoColors.softMint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _showGoalEditor ? 'Done editing Goal' : 'Edit Goal (B)',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: LifeEchoColors.primaryGreen,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (_showGoalEditor) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: LifeEchoColors.cardSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: LifeEchoColors.softMintBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Goal Sleep: ${b.sleepHours.toStringAsFixed(1)} h'),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoSlider(
                      value: b.sleepHours,
                      min: 5.0,
                      max: 10.0,
                      divisions: 10,
                      activeColor: LifeEchoColors.primaryGreen,
                      onChanged: (v) {
                        widget.onUpdateRoutineB(b.copyWith(sleepHours: v));
                      },
                    ),
                  ),
                  Text('Goal Water: ${b.waterLiters.toStringAsFixed(1)} L'),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoSlider(
                      value: b.waterLiters,
                      min: 0.5,
                      max: 3.0,
                      divisions: 5,
                      activeColor: LifeEchoColors.primaryGreen,
                      onChanged: (v) {
                        widget.onUpdateRoutineB(b.copyWith(waterLiters: v));
                      },
                    ),
                  ),
                  Text('Goal Activity: ${b.activityMinutes} min'),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoSlider(
                      value: b.activityMinutes.toDouble(),
                      min: 5,
                      max: 60,
                      divisions: 11,
                      activeColor: LifeEchoColors.primaryGreen,
                      onChanged: (v) {
                        widget.onUpdateRoutineB(b.copyWith(activityMinutes: v.round()));
                      },
                    ),
                  ),
                  Text('Goal Polluted areas max: ${b.pollutedMinutes} min'),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoSlider(
                      value: b.pollutedMinutes.toDouble(),
                      min: 10,
                      max: 120,
                      divisions: 11,
                      activeColor: LifeEchoColors.badgeOrangeText,
                      onChanged: (v) {
                        widget.onUpdateRoutineB(b.copyWith(pollutedMinutes: v.round()));
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 10),
          // Comparison table: A (Selected Day) vs B (Goal / Ideal)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(flex: 4, child: SizedBox()),
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          const Text(
                            'Selected (A)',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: LifeEchoColors.textDark,
                            ),
                          ),
                          Text(
                            current.dateLabel.split(',').first,
                            style: const TextStyle(
                              fontSize: 10,
                              color: LifeEchoColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          Text(
                            'Goal (B)',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: LifeEchoColors.primaryGreen,
                            ),
                          ),
                          Text(
                            'Ideal target',
                            style: TextStyle(
                              fontSize: 10,
                              color: LifeEchoColors.accentGreen,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _RoutineRow(
                  icon: CupertinoIcons.moon_stars,
                  label: 'Sleep / night',
                  valueA: '${_formatNum(a.sleepHours)} h',
                  valueB: '${_formatNum(b.sleepHours)} h',
                ),
                _RoutineRow(
                  icon: CupertinoIcons.drop,
                  label: 'Water / day',
                  valueA: '${_formatNum(a.waterLiters)} L',
                  valueB: '${_formatNum(b.waterLiters)} L',
                ),
                _RoutineRow(
                  icon: Icons.restaurant,
                  label: 'Balanced meals',
                  valueA: '${a.balancedMealsPerDay} of 3',
                  valueB: '${b.balancedMealsPerDay} of 3',
                ),
                _RoutineRow(
                  icon: Icons.directions_run,
                  label: 'Activity / day',
                  valueA: '${a.activityMinutes} min',
                  valueB: '${b.activityMinutes} min',
                ),
                _RoutineRow(
                  icon: CupertinoIcons.wind,
                  label: 'Polluted areas',
                  valueA: '${a.pollutedMinutes} min',
                  valueB: '${b.pollutedMinutes} min',
                ),
                _RoutineRow(
                  icon: Icons.eco,
                  label: 'Overall Score',
                  valueA: '${current.echoScore}/100',
                  valueB: '${b.projectedScore}/100',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Effort needed below the table for each habit to reach Goal (B)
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Effort needed to reach Goal',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: LifeEchoColors.textDark,
                      ),
                    ),
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: scoreGap.toDouble()),
                      duration: const Duration(milliseconds: 500),
                      builder: (context, val, _) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: LifeEchoColors.softMint,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            scoreGap == 0
                                ? 'Goal reached ✓'
                                : '+${val.round()} pts needed',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: LifeEchoColors.primaryGreen,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _EffortRow(
                  icon: CupertinoIcons.moon_stars,
                  label: 'Sleep',
                  effort: b.sleepHours > a.sleepHours
                      ? 'Sleep ${_formatNum(b.sleepHours - a.sleepHours)} h more'
                      : 'Goal met ✓',
                  isMet: a.sleepHours >= b.sleepHours,
                ),
                _EffortRow(
                  icon: CupertinoIcons.drop,
                  label: 'Water',
                  effort: b.waterLiters > a.waterLiters
                      ? 'Drink ${_formatNum(b.waterLiters - a.waterLiters)} L more'
                      : 'Goal met ✓',
                  isMet: a.waterLiters >= b.waterLiters,
                ),
                _EffortRow(
                  icon: Icons.restaurant,
                  label: 'Meals',
                  effort: b.balancedMealsPerDay > a.balancedMealsPerDay
                      ? 'Add ${b.balancedMealsPerDay - a.balancedMealsPerDay} balanced meal(s)'
                      : 'Goal met ✓',
                  isMet: a.balancedMealsPerDay >= b.balancedMealsPerDay,
                ),
                _EffortRow(
                  icon: Icons.directions_run,
                  label: 'Activity',
                  effort: b.activityMinutes > a.activityMinutes
                      ? 'Add ${b.activityMinutes - a.activityMinutes} min more'
                      : 'Goal met ✓',
                  isMet: a.activityMinutes >= b.activityMinutes,
                ),
                _EffortRow(
                  icon: CupertinoIcons.wind,
                  label: 'Air exposure',
                  effort: a.pollutedMinutes > b.pollutedMinutes
                      ? 'Reduce by ${a.pollutedMinutes - b.pollutedMinutes} min'
                      : 'Goal met ✓',
                  isMet: a.pollutedMinutes <= b.pollutedMinutes,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              widget.onSetGoalRoutine(b);
              setState(() => _goalSaved = true);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: LifeEchoColors.softMint,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: LifeEchoColors.softMintBorder),
              ),
              child: Center(
                child: Text(
                  _goalSaved
                      ? 'Goal Routine saved ✓'
                      : 'Save Goal Routine (B)',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: LifeEchoColors.primaryGreen,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          // Best Day Match highlight card
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LifeEchoColors.softMint,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: LifeEchoColors.softMintBorder),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${best.dateLabel.split(',').first} matched more of your goals',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: LifeEchoColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Best Day Score: ${best.echoScore}/100 • Today matches $goalMatchPercent% of Goal',
                        style: const TextStyle(
                          fontSize: 12,
                          color: LifeEchoColors.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(
                  Icons.eco,
                  size: 36,
                  color: LifeEchoColors.accentGreen,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Smart suggestions checklist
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
                  'Small changes for tomorrow',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: LifeEchoColors.textDark,
                  ),
                ),
                const SizedBox(height: 10),
                ...List.generate(suggestions.length, (i) {
                  final bool checked = _selectedChanges[i];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedChanges[i] = !_selectedChanges[i];
                        _tomorrowGoalsConfirmed = false;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Icon(
                            checked
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: checked
                                ? LifeEchoColors.primaryGreen
                                : LifeEchoColors.textMuted,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              suggestions[i],
                              style: const TextStyle(
                                fontSize: 13,
                                color: LifeEchoColors.textDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() => _tomorrowGoalsConfirmed = true);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: LifeEchoColors.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      _tomorrowGoalsConfirmed
                          ? "Tomorrow's goals saved ✓"
                          : "Set tomorrow's goals",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Center(
                  child: Text(
                    'Based on your logs, not a medical assessment.',
                    style: TextStyle(fontSize: 11, color: LifeEchoColors.textMuted),
                  ),
                ),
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

class _RoutineRow extends StatelessWidget {
  const _RoutineRow({
    required this.icon,
    required this.label,
    required this.valueA,
    required this.valueB,
  });

  final IconData icon;
  final String label;
  final String valueA;
  final String valueB;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Row(
              children: [
                Icon(icon, size: 16, color: LifeEchoColors.accentGreen),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(fontSize: 12, color: LifeEchoColors.textDark),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              decoration: BoxDecoration(
                color: LifeEchoColors.warmBeige,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                valueA,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: LifeEchoColors.textDark,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
              decoration: BoxDecoration(
                color: LifeEchoColors.softMint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                valueB,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: LifeEchoColors.primaryGreen,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EffortRow extends StatelessWidget {
  const _EffortRow({
    required this.icon,
    required this.label,
    required this.effort,
    required this.isMet,
  });

  final IconData icon;
  final String label;
  final String effort;
  final bool isMet;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: LifeEchoColors.accentGreen),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: LifeEchoColors.textDark,
                ),
              ),
            ],
          ),
          Text(
            effort,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isMet
                  ? LifeEchoColors.primaryGreen
                  : LifeEchoColors.badgeOrangeText,
            ),
          ),
        ],
      ),
    );
  }
}
