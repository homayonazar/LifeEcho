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
  // bool _isLoading = false; // Uncomment to enable tab loading spinner

  late List<DailyLog> _weeklyLogs;
  int _selectedDayIndex = 6; // Today, Sunday Nov 15

  WeeklyRoutine _routineB = const WeeklyRoutine(
    name: 'Routine B',
    subtitle: 'With improvements',
    sleepHours: 8.0,
    waterLiters: 2.0,
    mealsLabel: 'More balanced',
    balancedMealsPerDay: 3,
    activityMinutes: 30,
    pollutedMinutes: 30,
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
      // _isLoading = true;
    });
    // Uncomment below to show a 1-second spinner when switching tabs:
    // Future.delayed(const Duration(seconds: 1), () {
    //   if (mounted) {
    //     setState(() {
    //       _isLoading = false;
    //     });
    //   }
    // });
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
      mealsLabel: today.balancedMealsCount >= 3 ? 'Balanced' : 'Mostly unhealthy',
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
      body:
          // _isLoading
          //     ? const Center(
          //         child: CupertinoActivityIndicator(
          //           color: LifeEchoColors.primaryGreen,
          //           radius: 20.0,
          //           animating: true,
          //         ),
          //       )
          //     :
          _buildTabBody(_currentTabIndex, today),
      bottomNavigationBar: CupertinoTabBar(
        currentIndex: _currentTabIndex,
        onTap: _navigateToTab,
        backgroundColor: Colors.white,
        activeColor: LifeEchoColors.primaryGreen,
        inactiveColor: LifeEchoColors.textMuted,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.square_list),
            label: 'Log',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.slider_horizontal_3),
            label: 'Simulate',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.chart_bar),
            label: 'Week',
          ),
        ],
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
    return WeeklyOverviewScreen(
      weeklyLogs: _weeklyLogs,
      selectedDayIndex: _selectedDayIndex,
      onSelectDay: _selectDay,
      goalRoutine: _goalRoutine,
    );
  }
}
