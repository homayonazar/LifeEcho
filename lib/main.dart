import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'models/daily_habit.dart';
import 'screens/compare_tab.dart';
import 'screens/log_tab.dart';

void main() {
  runApp(const LifeEchoApp());
}

/// Root widget of the simplified LifeEcho app.
class LifeEchoApp extends StatelessWidget {
  const LifeEchoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LifeEcho',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryGreen),
      ),
      home: const LifeEchoHome(),
    );
  }
}

/// Parent StatefulWidget managing the list of logged days and the 2 tabs.
class LifeEchoHome extends StatefulWidget {
  const LifeEchoHome({super.key});

  @override
  State<LifeEchoHome> createState() => _LifeEchoHomeState();
}

class _LifeEchoHomeState extends State<LifeEchoHome> {
  int _currentTabIndex = 0;
  bool _isLoading = false;

  final List<DailyHabit> _days = [
    const DailyHabit(
      dayTitle: 'Day 1',
      sleepHours: 8.0,
      waterLiters: 2.0,
      activityMinutes: 30,
      mealsCount: 3,
      aqi: 45,
    ),
    const DailyHabit(
      dayTitle: 'Day 2',
      sleepHours: 6.0,
      waterLiters: 1.0,
      activityMinutes: 10,
      mealsCount: 2,
      aqi: 125,
    ),
  ];

  void _addDay(DailyHabit habit) {
    setState(() {
      _days.add(habit);
    });
  }

  void _deleteDay(int index) {
    setState(() {
      _days.removeAt(index);
    });
  }

  void _onTabTapped(int index) {
    if (index == _currentTabIndex) return;
    setState(() {
      _currentTabIndex = index;
      _isLoading = true;
    });
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
      backgroundColor: AppColors.background,
      tabBar: CupertinoTabBar(
        backgroundColor: Colors.white,
        activeColor: AppColors.primaryGreen,
        inactiveColor: AppColors.textMuted,
        onTap: _onTabTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.add_circled),
            label: 'Log',
          ),
          BottomNavigationBarItem(
            icon: Icon(CupertinoIcons.chart_bar),
            label: 'Compare',
          ),
        ],
      ),
      tabBuilder: (context, index) {
        return CupertinoTabView(
          builder: (context) {
            if (_isLoading) {
              return const Scaffold(
                backgroundColor: AppColors.background,
                body: Center(
                  child: CupertinoActivityIndicator(
                    color: AppColors.primaryGreen,
                    radius: 20.0,
                    animating: true,
                  ),
                ),
              );
            }
            if (index == 0) {
              return LogTab(
                days: _days,
                onAddDay: _addDay,
                onDeleteDay: _deleteDay,
              );
            }
            return CompareTab(days: _days);
          },
        );
      },
    );
  }
}
