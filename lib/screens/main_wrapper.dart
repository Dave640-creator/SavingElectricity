import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'home_screen.dart';
import 'tracker_screen.dart';
import 'garden_screen.dart';
import 'leaderboard_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _currentIndex = 0;
  final List<Widget> _screens = [
    const HomeScreen(),
    const TrackerScreen(),
    const GardenScreen(),
    const LeaderboardScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: FadeInUp(
        child: Container(
          margin: const EdgeInsets.all(20),
          height: 70,
          decoration: BoxDecoration(
            color: const Color(0xFF1E292E),
            borderRadius: BorderRadius.circular(30),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (i) => setState(() => _currentIndex = i),
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: const Color(0xFF00E676),
            unselectedItemColor: Colors.white30,
            type: BottomNavigationBarType.fixed,
            showSelectedLabels: false,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view_rounded),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_rounded),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.yard_outlined),
                label: "",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.emoji_events_outlined),
                label: "",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
