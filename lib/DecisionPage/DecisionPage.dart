import 'package:flutter/material.dart';
import 'dart:math';
import 'package:url_launcher/url_launcher.dart';

class DecisionPage extends StatefulWidget {
  @override
  _DecisionPageState createState() => _DecisionPageState();
}

class _DecisionPageState extends State<DecisionPage> {
  final List<Map<String, String>> decisions = [
    {
      "title": "Go for a walk",
      "action": "walk",
      "url": "https://www.healthline.com/fitness/benefits-of-walking"
    },
    {
      "title": "Read a book",
      "action": "read",
      "url": "https://www.gutenberg.org/"
    },
    {
      "title": "Try a new recipe",
      "action": "recipe",
      "url": "https://www.allrecipes.com/"
    },
    {
      "title": "Watch a movie",
      "action": "movie",
      "url": "https://www.imdb.com/chart/top/"
    },
    {
      "title": "Call a friend",
      "action": "call",
      "url": ""
    },
    {
      "title": "Do a quick workout",
      "action": "workout",
      "url": "https://www.youtube.com/results?search_query=quick+workout"
    },
    {
      "title": "Write a new idea",
      "action": "write",
      "url": ""
    },
    {
      "title": "Meditate for 5 minutes",
      "action": "meditate",
      "url": "https://www.headspace.com/meditation/meditation-for-beginners"
    },
    {
      "title": "Draw something",
      "action": "draw",
      "url": ""
    },
  ];

  String option1 = "";
  String option2 = "";
  String action1 = "";
  String action2 = "";
  String url1 = "";
  String url2 = "";
  int? selectedOption; // 1 أو 2

  void generateDecision() {
    final random = Random();
    Map<String, String> newOption1, newOption2;

    do {
      newOption1 = decisions[random.nextInt(decisions.length)];
      newOption2 = decisions[random.nextInt(decisions.length)];
    } while (newOption1["title"] == newOption2["title"]);

    setState(() {
      option1 = newOption1["title"]!;
      option2 = newOption2["title"]!;
      action1 = newOption1["action"]!;
      action2 = newOption2["action"]!;
      url1 = newOption1["url"]!;
      url2 = newOption2["url"]!;
      selectedOption = null;
    });
  }

  @override
  void initState() {
    super.initState();
    generateDecision();
  }

  void selectOption(int optionNumber) async {
    setState(() {
      selectedOption = optionNumber;
    });

    String chosen = optionNumber == 1 ? option1 : option2;
    String action = optionNumber == 1 ? action1 : action2;
    String url = optionNumber == 1 ? url1 : url2;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("You chose: $chosen"),
        duration: Duration(seconds: 2),
      ),
    );

    if (url.isNotEmpty) {
      Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } else {
      // أفعال داخلية
      print("Perform action: $action");
    }
  }

  Color getButtonColor(int buttonNumber) {
    if (selectedOption == null) return buttonNumber == 1 ? Colors.orangeAccent : Colors.lightBlueAccent;
    return selectedOption == buttonNumber ? Colors.green : Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Decision"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Pick one:",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => selectOption(1),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 80),
                backgroundColor: getButtonColor(1),
              ),
              child: Text(option1, style: TextStyle(fontSize: 20)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => selectOption(2),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 80),
                backgroundColor: getButtonColor(2),
              ),
              child: Text(option2, style: TextStyle(fontSize: 20)),
            ),
            SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: generateDecision,
              icon: Icon(Icons.refresh),
              label: Text("New Decision"),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

