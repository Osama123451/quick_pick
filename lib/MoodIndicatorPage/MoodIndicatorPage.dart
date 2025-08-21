import 'package:flutter/material.dart';

class MoodIndicatorPage extends StatefulWidget {
  @override
  _MoodIndicatorPageState createState() => _MoodIndicatorPageState();
}

class _MoodIndicatorPageState extends State<MoodIndicatorPage> {
  String? selectedMood;

  final List<Map<String, dynamic>> moods = [
    {"emoji": "😃", "label": "Happy", "tip": "Keep smiling and spread positivity!"},
    {"emoji": "😢", "label": "Sad", "tip": "It's okay to feel sad. Take a deep breath and be kind to yourself."},
    {"emoji": "😡", "label": "Angry", "tip": "Try to relax, listen to music, or go for a walk."},
    {"emoji": "😴", "label": "Tired", "tip": "Get some rest or take a short nap."},
    {"emoji": "🤩", "label": "Excited", "tip": "Channel your excitement into something productive today!"},
    {"emoji": "😌", "label": "Calm", "tip": "Enjoy the peace and stay mindful."},
  ];

  void selectMood(String mood, String tip) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MoodResultPage(mood: mood, tip: tip),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mood Indicator"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text("How do you feel today?",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            Expanded(
              child: GridView.builder(
                itemCount: moods.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 Emojis per row
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                ),
                itemBuilder: (context, index) {
                  final mood = moods[index];
                  return GestureDetector(
                    onTap: () => selectMood(mood["emoji"], mood["tip"]),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(mood["emoji"], style: TextStyle(fontSize: 40)),
                        SizedBox(height: 8),
                        Text(mood["label"], style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// صفحة عرض النتيجة
class MoodResultPage extends StatelessWidget {
  final String mood;
  final String tip;

  MoodResultPage({required this.mood, required this.tip});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Mood"),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(mood, style: TextStyle(fontSize: 60)),
              SizedBox(height: 20),
              Text(
                tip,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
