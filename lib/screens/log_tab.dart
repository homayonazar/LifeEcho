import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/daily_habit.dart';

/// Tab 1: Add and view daily habit logs using a + button and inline controls.
class LogTab extends StatefulWidget {
  const LogTab({
    super.key,
    required this.days,
    required this.onAddDay,
    required this.onDeleteDay,
  });

  final List<DailyHabit> days;
  final ValueChanged<DailyHabit> onAddDay;
  final ValueChanged<int> onDeleteDay;

  @override
  State<LogTab> createState() => _LogTabState();
}

class _LogTabState extends State<LogTab> {
  bool _showForm = false;
  double _sleepHours = 7.0;
  double _waterLiters = 1.5;
  int _activityMinutes = 20;
  int _mealsCount = 2;
  int _aqi = 60;

  void _saveNewDay() {
    final int nextNumber = widget.days.length + 1;
    final DailyHabit newHabit = DailyHabit(
      dayTitle: 'Day $nextNumber',
      sleepHours: _sleepHours,
      waterLiters: _waterLiters,
      activityMinutes: _activityMinutes,
      mealsCount: _mealsCount,
      aqi: _aqi,
    );
    widget.onAddDay(newHabit);
    setState(() {
      _showForm = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Row(
          children: [
            Icon(Icons.eco, color: AppColors.primaryGreen),
            SizedBox(width: 8),
            Text(
              'LifeEcho • Daily Log',
              style: TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        onPressed: () {
          setState(() {
            _showForm = !_showForm;
          });
        },
        child: Icon(_showForm ? Icons.close : Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
        children: [
          if (_showForm) _buildAddForm(),
          if (widget.days.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 60),
              child: Center(
                child: Text(
                  'Tap + to add your first day',
                  style: TextStyle(fontSize: 16, color: AppColors.textMuted),
                ),
              ),
            ),
          ...List.generate(widget.days.length, (index) {
            final DailyHabit day = widget.days[index];
            return _DayCard(
              day: day,
              onDelete: () => widget.onDeleteDay(index),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildAddForm() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryGreen),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'New Log (Day ${widget.days.length + 1})',
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryGreen,
            ),
          ),
          const SizedBox(height: 12),
          Text('Sleep: ${_sleepHours.toStringAsFixed(1)} h'),
          SizedBox(
            width: double.infinity,
            child: CupertinoSlider(
              value: _sleepHours,
              min: 4.0,
              max: 10.0,
              divisions: 12,
              activeColor: AppColors.primaryGreen,
              onChanged: (v) => setState(() => _sleepHours = v),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Water: ${_waterLiters.toStringAsFixed(2)} L'),
              Row(
                children: [
                  IconButton(
                    onPressed: _waterLiters > 0.25
                        ? () => setState(() => _waterLiters -= 0.25)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  IconButton(
                    onPressed: _waterLiters < 4.0
                        ? () => setState(() => _waterLiters += 0.25)
                        : null,
                    icon: const Icon(Icons.add_circle_outline, color: AppColors.primaryGreen),
                  ),
                ],
              ),
            ],
          ),
          Text('Activity: $_activityMinutes min'),
          SizedBox(
            width: double.infinity,
            child: CupertinoSlider(
              value: _activityMinutes.toDouble(),
              min: 0,
              max: 90,
              divisions: 18,
              activeColor: AppColors.primaryGreen,
              onChanged: (v) => setState(() => _activityMinutes = v.round()),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Balanced Meals: $_mealsCount / 3'),
              Row(
                children: [
                  IconButton(
                    onPressed: _mealsCount > 0
                        ? () => setState(() => _mealsCount--)
                        : null,
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  IconButton(
                    onPressed: _mealsCount < 3
                        ? () => setState(() => _mealsCount++)
                        : null,
                    icon: const Icon(Icons.add_circle_outline, color: AppColors.primaryGreen),
                  ),
                ],
              ),
            ],
          ),
          Text('Air Quality (AQI): $_aqi'),
          SizedBox(
            width: double.infinity,
            child: CupertinoSlider(
              value: _aqi.toDouble(),
              min: 20,
              max: 200,
              divisions: 18,
              activeColor: AppColors.accentGreen,
              onChanged: (v) => setState(() => _aqi = v.round()),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _saveNewDay,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryGreen,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Save Day',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({required this.day, required this.onDelete});

  final DailyHabit day;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                day.dayTitle,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.softMint,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Score: ${day.echoScore}/100',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryGreen,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete_outline, size: 20, color: AppColors.textMuted),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Sleep: ${day.sleepHours.toStringAsFixed(1)}h',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              Text('Water: ${day.waterLiters.toStringAsFixed(2)}L',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              Text('Activity: ${day.activityMinutes}m',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Meals: ${day.mealsCount}/3',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              Text('Air AQI: ${day.aqi}',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
        ],
      ),
    );
  }
}
