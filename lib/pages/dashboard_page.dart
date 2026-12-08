
import 'dart:math';
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int number1 = 0;
  int number2 = 0;
  int correct = 0;
  int incorrect = 0;
  int round = 0;

  bool gameOver = false;

  String message = 'Guess the next number!';

  final Random random = Random();

  @override
  void initState() {
    super.initState();
    resetGame();
  }

  void generateNumbers() {
    number1 = random.nextInt(100) + 1;

    do {
      number2 = random.nextInt(100) + 1;
    } while (number1 == number2);
  }

  void checkAnswer(bool higher) {
    if (gameOver) return;

    bool isCorrect = higher
        ? number2 > number1
        : number2 < number1;

    setState(() {
      if (isCorrect) {
        correct++;
        message = 'Correct!';
      } else {
        incorrect++;
        message = 'Wrong answer!';
      }

      round++;

      if (round == 10) {
        gameOver = true;
        message = 'Game Over!';
      } else {
        generateNumbers();
      }
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 0;
      gameOver = false;
      message = 'Guess the next number!';
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,

      appBar: AppBar(
        title: const Text(
          'Higher or Lower',
          style: TextStyle(fontSize: 24, color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text(
                message,
                style: const TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Current Number',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                '$number1',
                style: const TextStyle(
                  fontSize: 75,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Will the next number be higher or lower?',
                style: TextStyle(
                  fontSize: 19,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: gameOver
                          ? null
                          : () => checkAnswer(false),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 65),
                      ),
                      child: const Text(
                        'LOWER',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: gameOver
                          ? null
                          : () => checkAnswer(true),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size(0, 65),
                      ),
                      child: const Text(
                        'HIGHER',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              Text(
                'Round: $round / 10',
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Correct Answers: $correct',
                style: const TextStyle(
                  fontSize: 19,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Incorrect Answers: $incorrect',
                style: const TextStyle(
                  fontSize: 19,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 45),

              ElevatedButton(
                onPressed: resetGame,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(160, 50),
                ),
                child: const Text(
                  'RESET GAME',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
