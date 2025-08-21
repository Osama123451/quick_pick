import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class MinuteChallengePage extends StatefulWidget {
  @override
  _MinuteChallengePageState createState() => _MinuteChallengePageState();
}

class _MinuteChallengePageState extends State<MinuteChallengePage> {
  final Random random = Random();

  final List<Map<String, Object>> allQuestions = [
    {
      "question": "I speak without a mouth and hear without ears. What am I?",
      "options": ["Echo", "Shadow", "Wind", "Light"],
      "answer": "Echo"
    },
    {
      "question": "What has keys but can't open locks?",
      "options": ["Piano", "Map", "Door", "Code"],
      "answer": "Piano"
    },
    {
      "question": "What can travel around the world while staying in a corner?",
      "options": ["Stamp", "Airplane", "Clock", "Sun"],
      "answer": "Stamp"
    },
    {
      "question": "The more you take, the more you leave behind. What am I?",
      "options": ["Footsteps", "Time", "Shadow", "Air"],
      "answer": "Footsteps"
    },
    {
      "question": "What has hands but cannot clap?",
      "options": ["Clock", "Robot", "Tree", "Door"],
      "answer": "Clock"
    },
    {
      "question": "What has a head, a tail, but no body?",
      "options": ["Coin", "Snake", "Comet", "Arrow"],
      "answer": "Coin"
    },
    {
      "question": "What goes up but never comes down?",
      "options": ["Age", "Balloon", "Smoke", "Rain"],
      "answer": "Age"
    },
    {
      "question": "What is always in front of you but can’t be seen?",
      "options": ["Future", "Shadow", "Air", "Thoughts"],
      "answer": "Future"
    },
    {
      "question": "The more you take away from me, the bigger I get. What am I?",
      "options": ["Hole", "Shadow", "Debt", "Secret"],
      "answer": "Hole"
    },
    {
      "question": "What has to be broken before you can use it?",
      "options": ["Egg", "Glass", "Promise", "Lock"],
      "answer": "Egg"
    },
  ];

  late List<Map<String, Object>> quizQuestions; // نسخة shuffled
  int questionIndex = 0;
  int score = 0;
  Map<int, Color> buttonColors = {};
  bool answered = false;

  // المؤقت
  int remainingSeconds = 60;
  Timer? countdownTimer;

  @override
  void initState() {
    super.initState();
    quizQuestions = List.from(allQuestions)..shuffle(); // خلط الأسئلة
    startTimer();
  }

  void startTimer() {
    countdownTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
        endChallenge();
      }
    });
  }

  void endChallenge() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text("⏰ الوقت انتهى!"),
        content: Text("نتيجتك: $score نقطة"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              resetGame();
            },
            child: Text("إعادة المحاولة"),
          ),
        ],
      ),
    );
  }

  void resetGame() {
    setState(() {
      score = 0;
      questionIndex = 0;
      remainingSeconds = 60;
      quizQuestions = List.from(allQuestions)..shuffle();
      buttonColors = {};
      answered = false;
    });
    startTimer();
  }

  void nextQuestion() {
    if (questionIndex < quizQuestions.length - 1) {
      setState(() {
        questionIndex++;
        buttonColors = {};
        answered = false;
      });
    } else {
      endChallenge();
    }
  }

  void answerQuestion(String selected) {
    if (answered) return;

    final options = (quizQuestions[questionIndex]["options"] as List<String>?);
    final correct = quizQuestions[questionIndex]["answer"] as String?;

    if (options == null || correct == null) return;

    setState(() {
      answered = true;
      if (selected == correct) {
        buttonColors[options.indexOf(selected)] = Colors.green;
        score++;
      } else {
        buttonColors[options.indexOf(selected)] = Colors.red;
        buttonColors[options.indexOf(correct)] = Colors.green;
      }
    });

    Timer(Duration(seconds: 2), nextQuestion);
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final options = (quizQuestions[questionIndex]["options"] as List<String>?);
    final question = quizQuestions[questionIndex]["question"] as String?;

    return Scaffold(
      appBar: AppBar(
        title: Text("Minute Challenge"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("⏳ الوقت المتبقي: $remainingSeconds ثانية",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Score: $score",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text(question ?? "",
                style: TextStyle(fontSize: 22), textAlign: TextAlign.center),
            SizedBox(height: 20),
            ...List.generate(options?.length ?? 0, (index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                child: ElevatedButton(
                  onPressed: () => answerQuestion(options![index]),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 60),
                    backgroundColor: buttonColors[index] ?? Colors.grey,
                  ),
                  child: Text(options![index], style: TextStyle(fontSize: 18)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

