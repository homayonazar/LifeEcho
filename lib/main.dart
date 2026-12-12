import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'models/life_echo_models.dart';
import 'screens/daily_log_screen.dart';
import 'screens/home_screen.dart';
import 'screens/insights_screen.dart';
import 'screens/simulator_screen.dart';

void main() {
  runApp(const LifeEchoApp());
}

/// Root application widget for LifeEcho.
class LifeEchoApp extends StatelessWidget {
  const LifeEchoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeEcho',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: LifeEchoColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: LifeEchoColors.primaryGreen,
        ),
        useMaterial3: true,
      ),
      home: const LifeEchoShell(),
    );
  }
}

/// Parent StatefulWidget managing weekly logs, selected day, routines, and tabs.
class LifeEchoShell extends StatefulWidget {
  const LifeEchoShell({super.key});

  @override
  State<LifeEchoShell> createState() => _LifeEchoShellState();
}

class _LifeEchoShellState extends State<LifeEchoShell> {
  int _currentTabIndex = 0;

  late List<DailyLog> _weeklyLogs;
  int _selectedDayIndex = 3; // Today, November 12

  WeeklyRoutine _routineB = const WeeklyRoutine(
    name: 'Routine B',
    subtitle: 'Small improvements',
    sleepHours: 8.0,
    waterLiters: 2.0,
    mealsLabel: 'More balanced',
    balancedMealsPerDay: 3,
    activityMinutes: 30,
    pollutedMinutes: 20,
  );

  late WeeklyRoutine _goalRoutine;

  @override
  void initState() {
    super.initState();
    _weeklyLogs = createInitialWeeklyLogs();
    _goalRoutine = _routineB;
  }

  void _selectDay(int index) {
    setState(() {
      _selectedDayIndex = index;
    });
  }

  void _updateSelectedDay(DailyLog updatedLog) {
    setState(() {
      _weeklyLogs[_selectedDayIndex] = updatedLog;
    });
  }

  void _navigateToTab(int tabIndex) {
    if (tabIndex == _currentTabIndex) return;
    setState(() {
      _currentTabIndex = tabIndex;
    });
  }

  void _updateRoutineB(WeeklyRoutine updated) {
    setState(() {
      _routineB = updated;
    });
  }

  void _setGoalRoutine(WeeklyRoutine goal) {
    setState(() {
      _goalRoutine = goal;
    });
  }

  WeeklyRoutine _buildCurrentRoutineA() {
    final DailyLog today = _weeklyLogs[_selectedDayIndex];
    return WeeklyRoutine(
      name: 'Routine A',
      subtitle: 'Current habits',
      sleepHours: today.sleepHours,
      waterLiters: today.waterLiters,
      mealsLabel:
          today.balancedMealsCount >= 3 ? 'Balanced' : 'Mostly takeaway',
      balancedMealsPerDay: today.balancedMealsCount,
      activityMinutes: today.activityMinutes,
      pollutedMinutes: today.pollutedMinutes,
    );
  }

  @override
  Widget build(BuildContext context) {
    final DailyLog today = _weeklyLogs[_selectedDayIndex];

    return Scaffold(
      backgroundColor: LifeEchoColors.background,
      body: _buildTabBody(_currentTabIndex, today),
      bottomNavigationBar: _LifeEchoBottomBar(
        currentIndex: _currentTabIndex,
        onTap: _navigateToTab,
      ),
    );
  }

  Widget _buildTabBody(int index, DailyLog today) {
    if (index == 0) {
      return HomeScreen(
        weeklyLogs: _weeklyLogs,
        selectedDayIndex: _selectedDayIndex,
        goalRoutine: _goalRoutine,
        onSelectDay: _selectDay,
        onNavigateToTab: _navigateToTab,
      );
    }
    if (index == 1) {
      return DailyLogScreen(
        weeklyLogs: _weeklyLogs,
        selectedDayIndex: _selectedDayIndex,
        goalRoutineName: _goalRoutine.name,
        onSelectDay: _selectDay,
        onUpdateDay: _updateSelectedDay,
        onNavigateToTab: _navigateToTab,
      );
    }
    if (index == 2) {
      return SimulatorScreen(
        weeklyLogs: _weeklyLogs,
        selectedDayIndex: _selectedDayIndex,
        onSelectDay: _selectDay,
        echoScore: today.echoScore,
        routineA: _buildCurrentRoutineA(),
        routineB: _routineB,
        goalRoutineName: _goalRoutine.name,
        onUpdateRoutineB: _updateRoutineB,
        onSetGoalRoutine: _setGoalRoutine,
      );
    }
    return InsightsScreen(
      weeklyLogs: _weeklyLogs,
      selectedDayIndex: _selectedDayIndex,
      onSelectDay: _selectDay,
      goalRoutine: _goalRoutine,
    );
  }
}

class _LifeEchoBottomBar extends StatelessWidget {
  const _LifeEchoBottomBar({
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    const List<({IconData icon, String label})> items = [
      (icon: CupertinoIcons.home, label: 'Home'),
      (icon: CupertinoIcons.doc_text, label: 'Log'),
      (icon: Icons.spa_outlined, label: 'Simulate'),
      (icon: CupertinoIcons.chart_bar_alt_fill, label: 'Insights'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: LifeEchoColors.divider, width: 0.8),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final bool active = i == currentIndex;
              return GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? const Color(0xFFD5F0DF)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[i].icon,
                        size: 22,
                        color: active
                            ? LifeEchoColors.primaryGreen
                            : LifeEchoColors.textDark,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        items[i].label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              active ? FontWeight.w700 : FontWeight.w500,
                          color: active
                              ? LifeEchoColors.primaryGreen
                              : LifeEchoColors.textDark,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
