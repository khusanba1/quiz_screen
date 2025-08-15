import 'package:flutter/material.dart';
import 'package:quiz_app2/ui/page/home/history_screen.dart';
import 'package:quiz_app2/ui/page/home/quiz_screen.dart';
import 'package:quiz_app2/ui/page/home/settings_screen.dart';
import 'package:quiz_app2/ui/widget/color.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: index,
          children: [QuizScreen(), HistoryScreen(), SettingsScreen()],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (i) {
          setState(() {
            index = i;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/ic_home.png',
              width: 24,
              height: 24,
              color: index == 0 ? MColor.accent : Colors.grey,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/ic_history.png',
              width: 24,
              height: 24,
              color: index == 1 ? MColor.accent : Colors.grey,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/ic_profile.png',
              width: 24,
              height: 24,
              color: index == 2 ? MColor.accent : Colors.grey,
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
