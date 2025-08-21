import 'dart:math';
import 'package:flutter/material.dart';

class RandomChoicePage extends StatefulWidget {
  @override
  _RandomChoicePageState createState() => _RandomChoicePageState();
}

class _RandomChoicePageState extends State<RandomChoicePage> {
  final Random random = Random();

  final List<List<String>> predefinedChoices = [
    ["Workout today 💪", "Take a rest 😴"],
    ["Eat healthy 🥗", "Burger 🍔"],
    ["Study 📚", "Play games 🎮"],
    ["Go out with friends 👯‍♂️", "Stay at home 🏠"],
    ["Drink tea ☕", "Drink coffee 🫘"],
    ["Read a book 📖", "Watch a movie 🎬"],
    ["Write diary ✍️", "Play on phone 📱"],
    ["Learn a new skill 🧑‍💻", "Watch YouTube ▶️"],
  ];

  List<String>? todayChoice;
  TextEditingController _controller = TextEditingController();

  void pickPredefinedChoice() {
    setState(() {
      todayChoice = predefinedChoices[random.nextInt(predefinedChoices.length)];
    });
  }

  void pickCustomChoice() {
    final input = _controller.text.trim();
    if (input.isEmpty) return;

    final userChoices = input.split(RegExp(r'[,،\n]')).map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

    if (userChoices.isNotEmpty) {
      final randomChoice = userChoices[random.nextInt(userChoices.length)];
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChoiceResultPage(choice: randomChoice),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    pickPredefinedChoice();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Random Choice"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Section 1: predefined choices
            Text("Pick one 👇",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            if (todayChoice != null) ...[
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChoiceResultPage(choice: todayChoice![0]),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60),
                  backgroundColor: Colors.teal,
                ),
                child: Text(todayChoice![0],
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChoiceResultPage(choice: todayChoice![1]),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 60),
                  backgroundColor: Colors.orange,
                ),
                child: Text(todayChoice![1],
                    style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: pickPredefinedChoice,
                icon: Icon(Icons.refresh),
                label: Text("Change predefined options"),
              ),
            ],

            Divider(height: 40, thickness: 1),

            // Section 2: user custom choices
            Text("Or enter your own options:",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter choices separated by comma or new line",
              ),
              maxLines: 4,
            ),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: pickCustomChoice,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.blueGrey,
              ),
              child: Text("Pick Random from My List",
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

// Result Page
class ChoiceResultPage extends StatelessWidget {
  final String choice;

  ChoiceResultPage({required this.choice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Decision"),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Text(
          "🎉 Your choice: $choice",
          style: TextStyle(fontSize: 26),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
