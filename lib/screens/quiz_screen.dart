
import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/question.dart';
import '../models/quiz_questions.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  int? selectedAnswerIndex;
  int score = 0;

  List<Question> shuffledQuestions = [];

  int remainingSeconds = 20;
  Timer? quizTimer;

  // Initialize and shuffle questions
  @override
  void initState() {
    super.initState();

    shuffledQuestions = List<Question>.from(quizQuestions);
    shuffledQuestions.shuffle(Random());

    startTimer();
  }

  // Start 20-second timer
  void startTimer() {
    quizTimer?.cancel();
    remainingSeconds = 20;

    quizTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (remainingSeconds > 1) {
          setState(() {
            remainingSeconds--;
          });
        } else {
          setState(() {
            remainingSeconds = 0;
          });

          timer.cancel();
          goToNextQuestion();
        }
      },
    );
  }

  // Move to next question and calculate score
  Future<void> goToNextQuestion() async {
    quizTimer?.cancel();

    final currentQuestion =
        shuffledQuestions[currentQuestionIndex];

    // Count correct answer only once
    if (selectedAnswerIndex ==
        currentQuestion.correctAnswerIndex) {
      score++;
    }

    // Move to next question
    if (currentQuestionIndex <
        shuffledQuestions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswerIndex = null;
        remainingSeconds = 20;
      });

      startTimer();
    } else {
      // Get saved high score
      final prefs = await SharedPreferences.getInstance();

      int highScore = prefs.getInt('highScore') ?? 0;

      // Save new high score
      if (score > highScore) {
        highScore = score;
        await prefs.setInt('highScore', highScore);
      }

      if (!mounted) return;

      // Open Result Screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            score: score,
            totalQuestions: shuffledQuestions.length,
            highScore: highScore,
          ),
        ),
      );
    }
  }

  // Stop timer when leaving screen
  @override
  void dispose() {
    quizTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion =
        shuffledQuestions[currentQuestionIndex];

    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Quiz'),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Question progress
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) /
                  shuffledQuestions.length,
              minHeight: 5,
            ),

            // Question and options
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // Question number
                    Text(
                      'Question ${currentQuestionIndex + 1} '
                      'of ${shuffledQuestions.length}',
                      style: TextStyle(
                        fontSize: 16,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Timer display
                    Center(
                      child: Column(
                        children: [
                          Icon(
                            Icons.timer_rounded,
                            size: 35,
                            color: remainingSeconds <= 5
                                ? Colors.redAccent
                                : colors.primary,
                          ),

                          const SizedBox(height: 5),

                          Text(
                            '$remainingSeconds seconds',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                              color: remainingSeconds <= 5
                                  ? Colors.redAccent
                                  : colors.onSurface,
                            ),
                          ),

                          const Text(
                            'TIME REMAINING',
                            style: TextStyle(
                              fontSize: 12,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Question text
                    Text(
                      currentQuestion.questionText,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurface,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Answer options
                    ...List.generate(
                      currentQuestion.options.length,
                      (index) {
                        final isSelected =
                            selectedAnswerIndex == index;

                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: 12,
                          ),

                          child: SizedBox(
                            width: double.infinity,

                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isSelected
                                    ? colors.primary
                                    : colors.surface,

                                foregroundColor: isSelected
                                    ? colors.onPrimary
                                    : colors.onSurface,

                                padding: const EdgeInsets.all(18),

                                alignment: Alignment.centerLeft,

                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(14),

                                  side: BorderSide(
                                    color: isSelected
                                        ? colors.primary
                                        : colors.outline,
                                  ),
                                ),
                              ),

                              onPressed: () {
                                setState(() {
                                  selectedAnswerIndex = index;
                                });
                              },

                              child: Text(
                                '${String.fromCharCode(65 + index)}. '
                                '${currentQuestion.options[index]}',
                                style: const TextStyle(
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            // Next / Finish button
            Padding(
              padding: const EdgeInsets.all(20),

              child: SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: selectedAnswerIndex == null
                      ? null
                      : goToNextQuestion,

                  child: Text(
                    currentQuestionIndex ==
                            shuffledQuestions.length - 1
                        ? 'Finish Quiz'
                        : 'Next Question',

                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
