import 'dart:math';
import 'package:flutter/material.dart';

class QuickIdeaPage extends StatefulWidget {
  @override
  _QuickIdeaPageState createState() => _QuickIdeaPageState();
}

class _QuickIdeaPageState extends State<QuickIdeaPage> {
  final Random random = Random();

  final List<String> ideas = [
    "Take a 5-minute walk 🚶",
    "Write down 3 things you’re grateful for ✍️",
    "Drink a glass of water 💧",
    "Send a positive message to a friend 💌",
    "Read 2 pages of a book 📖",
    "Do 10 push-ups 💪",
    "Listen to your favorite song 🎵",
    "Meditate for 1 minute 🧘",
    "Organize your desk 🗂️",
    "Learn a new English word 📚",
  ];

  String? currentIdea;

  void generateIdea() {
    setState(() {
      currentIdea = ideas[random.nextInt(ideas.length)];
    });
  }

  @override
  void initState() {
    super.initState();
    generateIdea(); // أول ما يفتح الصفحة يطلع فكرة
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Quick Idea"),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("💡 Quick Idea",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 30),
              Text(
                currentIdea ?? "",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: generateIdea,
                icon: Icon(Icons.refresh),
                label: Text("Give me an idea"),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  backgroundColor: Colors.teal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
