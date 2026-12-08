import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/life_echo_models.dart';
import '../widgets/life_echo_header.dart';

/// Daily Log screen for recording water, sleep, meals, activity, and environment.
class DailyLogScreen extends StatefulWidget {
  const DailyLogScreen({
    super.key,
    required this.weeklyLogs,
    required this.selectedDayIndex,
    required this.goalRoutineName,
    required this.onSelectDay,
    required this.onUpdateDay,
    required this.onNavigateToTab,
  });

  final List<DailyLog> weeklyLogs;
  final int selectedDayIndex;
  final String goalRoutineName;
  final ValueChanged<int> onSelectDay;
  final ValueChanged<DailyLog> onUpdateDay;
  final ValueChanged<int> onNavigateToTab;

  @override
  State<DailyLogScreen> createState() => _DailyLogScreenState();
}

class _DailyLogScreenState extends State<DailyLogScreen> {
  bool _showSleepEditor = false;
  bool _showActivityEditor = false;
  bool _showEnvironmentEditor = false;
  bool _savedMessageVisible = false;

  DailyLog get _currentLog => widget.weeklyLogs[widget.selectedDayIndex];

  void _addWater() {
    final double next = (_currentLog.waterLiters + 0.25).clamp(0.0, 3.0);
    widget.onUpdateDay(_currentLog.copyWith(waterLiters: next));
  }

  void _removeWater() {
    final double next = (_currentLog.waterLiters - 0.25).clamp(0.0, 3.0);
    widget.onUpdateDay(_currentLog.copyWith(waterLiters: next));
  }

  void _toggleMeal(String meal) {
    if (meal == 'breakfast') {
      widget.onUpdateDay(_currentLog.copyWith(hasBreakfast: !_currentLog.hasBreakfast));
    } else if (meal == 'lunch') {
      widget.onUpdateDay(_currentLog.copyWith(hasLunch: !_currentLog.hasLunch));
    } else {
      widget.onUpdateDay(_currentLog.copyWith(hasDinner: !_currentLog.hasDinner));
    }
  }

  @override
  Widget build(BuildContext context) {
    final DailyLog log = _currentLog;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        children: [
          LifeEchoHeader(
            echoScore: log.echoScore,
            goalRoutineName: widget.goalRoutineName,
          ),
          const SizedBox(height: 16),
          const Text(
            'Daily log',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: LifeEchoColors.textDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'A little check-in for a healthier routine.',
            style: TextStyle(fontSize: 14, color: LifeEchoColors.textMuted),
          ),
          const SizedBox(height: 14),
          // Date switcher
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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
                Text(
                  log.dateLabel,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: LifeEchoColors.textDark,
                  ),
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
          const SizedBox(height: 12),
          // Water Card
          _LogCard(
            icon: CupertinoIcons.drop,
            iconBg: LifeEchoColors.softMint,
            iconColor: LifeEchoColors.accentGreen,
            title: 'Water',
            subtitle: '${_formatNum(log.waterLiters)} L',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: _removeWater,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: LifeEchoColors.warmBeige,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: LifeEchoColors.divider),
                    ),
                    child: const Text(
                      '- 250 ml',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: LifeEchoColors.textDark,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _addWater,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: LifeEchoColors.primaryGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      '+ 250 ml',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Sleep Card with inline CupertinoSlider
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        color: LifeEchoColors.badgeOrangeBg,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        CupertinoIcons.moon_stars,
                        color: LifeEchoColors.badgeOrangeText,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Sleep',
                            style: TextStyle(fontSize: 13, color: LifeEchoColors.textMuted),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${_formatNum(log.sleepHours)} h',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: LifeEchoColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: LifeEchoColors.warmBeige,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Last night',
                        style: TextStyle(fontSize: 12, color: LifeEchoColors.textMuted),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() => _showSleepEditor = !_showSleepEditor);
                      },
                      icon: const Icon(Icons.edit, size: 18, color: LifeEchoColors.textMuted),
                    ),
                  ],
                ),
                if (_showSleepEditor) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoSlider(
                      value: log.sleepHours,
                      min: 3.0,
                      max: 11.0,
                      divisions: 16,
                      activeColor: LifeEchoColors.primaryGreen,
                      onChanged: (value) {
                        widget.onUpdateDay(log.copyWith(sleepHours: value));
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Meals Card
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
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        color: LifeEchoColors.softMint,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.restaurant,
                        color: LifeEchoColors.accentGreen,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Meals',
                            style: TextStyle(fontSize: 13, color: LifeEchoColors.textMuted),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Balanced meals: ${log.balancedMealsCount} of 3',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: LifeEchoColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _MealChip(
                      label: 'Breakfast',
                      done: log.hasBreakfast,
                      onTap: () => _toggleMeal('breakfast'),
                    ),
                    const SizedBox(width: 6),
                    _MealChip(
                      label: 'Lunch',
                      done: log.hasLunch,
                      onTap: () => _toggleMeal('lunch'),
                    ),
                    const SizedBox(width: 6),
                    _MealChip(
                      label: 'Dinner',
                      done: log.hasDinner,
                      onTap: () => _toggleMeal('dinner'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Activity Card with inline CupertinoSlider
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: LifeEchoColors.cardSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: LifeEchoColors.divider),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: const BoxDecoration(
                        color: LifeEchoColors.softMint,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.directions_run,
                        color: LifeEchoColors.primaryGreen,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Activity',
                            style: TextStyle(fontSize: 13, color: LifeEchoColors.textMuted),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            log.activityLabel,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: LifeEchoColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        setState(() => _showActivityEditor = !_showActivityEditor);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: LifeEchoColors.primaryGreen,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          _showActivityEditor ? 'Done' : '+ Add',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (_showActivityEditor) ...[
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoSlider(
                      value: log.activityMinutes.toDouble(),
                      min: 0,
                      max: 90,
                      divisions: 18,
                      activeColor: LifeEchoColors.primaryGreen,
                      onChanged: (value) {
                        final int mins = value.round();
                        widget.onUpdateDay(
                          log.copyWith(
                            activityMinutes: mins,
                            activityLabel: '$mins min walk',
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Environment Card with inline CupertinoSlider
          GestureDetector(
            onTap: () {
              setState(() => _showEnvironmentEditor = !_showEnvironmentEditor);
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: LifeEchoColors.cardSurface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: LifeEchoColors.divider),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(
                          color: LifeEchoColors.softMint,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          CupertinoIcons.wind,
                          color: LifeEchoColors.accentGreen,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Environment',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: LifeEchoColors.textDark,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Tap to adjust AQI & exposure',
                              style: TextStyle(
                                fontSize: 11,
                                color: LifeEchoColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Text(
                                log.airQualityLabel,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: LifeEchoColors.textDark,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                decoration: BoxDecoration(
                                  color: log.aqi > 100
                                      ? LifeEchoColors.badgeOrangeBg
                                      : LifeEchoColors.softMint,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'AQI ${log.aqi}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: log.aqi > 100
                                        ? LifeEchoColors.badgeOrangeText
                                        : LifeEchoColors.primaryGreen,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: LifeEchoColors.softMint,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'Polluted: ${log.pollutedMinutes} m',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: LifeEchoColors.primaryGreen,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (_showEnvironmentEditor) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Air Quality: AQI ${log.aqi}',
                      style: const TextStyle(fontSize: 12, color: LifeEchoColors.textMuted),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoSlider(
                        value: log.aqi.toDouble(),
                        min: 20,
                        max: 200,
                        divisions: 18,
                        activeColor: LifeEchoColors.accentGreen,
                        onChanged: (value) {
                          widget.onUpdateDay(log.copyWith(aqi: value.round()));
                        },
                      ),
                    ),
                    Text(
                      'Time in polluted areas: ${log.pollutedMinutes} min',
                      style: const TextStyle(fontSize: 12, color: LifeEchoColors.textMuted),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: CupertinoSlider(
                        value: log.pollutedMinutes.toDouble(),
                        min: 0,
                        max: 150,
                        divisions: 15,
                        activeColor: LifeEchoColors.badgeOrangeText,
                        onChanged: (value) {
                          widget.onUpdateDay(
                            log.copyWith(pollutedMinutes: value.round()),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () => widget.onNavigateToTab(3),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.compare_arrows, size: 18, color: LifeEchoColors.primaryGreen),
                SizedBox(width: 6),
                Text(
                  'Compare with previous day',
                  style: TextStyle(
                    color: LifeEchoColors.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                setState(() => _savedMessageVisible = true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: LifeEchoColors.primaryGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                'Save daily log',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          if (_savedMessageVisible) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: LifeEchoColors.softMint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Saved ${log.dateLabel} • Echo Score: ${log.echoScore}/100',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: LifeEchoColors.primaryGreen,
                ),
              ),
            ),
          ],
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

class _LogCard extends StatelessWidget {
  const _LogCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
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
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: LifeEchoColors.textMuted,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: LifeEchoColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}

class _MealChip extends StatelessWidget {
  const _MealChip({
    required this.label,
    required this.done,
    required this.onTap,
  });

  final String label;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: done ? LifeEchoColors.softMint : LifeEchoColors.warmBeige,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: done ? LifeEchoColors.softMintBorder : LifeEchoColors.divider,
          ),
        ),
        child: Text(
          done ? '$label ✓' : '+ $label',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: done ? LifeEchoColors.primaryGreen : LifeEchoColors.textMuted,
          ),
        ),
      ),
    );
  }
}
