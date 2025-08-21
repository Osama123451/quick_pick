import 'package:flutter/material.dart';

import 'DecisionPage/DecisionPage.dart';
import 'MinuteChallengePage/MinuteChallengePage.dart';
import 'MoodIndicatorPage/MoodIndicatorPage.dart';
import 'QuickIdeaPage/QuickIdeaPage.dart';
import 'RandomChoicePage/RandomChoicePage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quick Pick App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _buildCard(
              context,
              Icons.check_circle,
              "Decision",
              Colors.blue,
              DecisionPage(),
            ),
            _buildCard(
              context,
              Icons.alarm,
              "Minute Challenge",
              Colors.green,
              MinuteChallengePage(),
            ),
            _buildCard(
              context,
              Icons.casino,
              "Random Choice",
              Colors.brown,
              RandomChoicePage(),
            ),
            _buildCard(
              context,
              Icons.lightbulb,
              "Quick Idea",
              Colors.red,
              QuickIdeaPage(),
            ),
            _buildCard(
              context,
              Icons.mood,
              "Mood Indicator",
              Colors.lightBlue,
              MoodIndicatorPage(),
            ),
          ],
        ),
      ),
    );
  }

  // كارت قابل للضغط
  Widget _buildCard(BuildContext context, IconData icon, String text,
      Color color, Widget page) {
    return InkWell(
      onTap: () {
        // عند الضغط → انتقل للصفحة المطلوبة
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 40),
            SizedBox(height: 8),
            Text(
              text,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}