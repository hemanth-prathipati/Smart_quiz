
import 'package:flutter/material.dart';
import 'quiz_screen.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final int highScore;

  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.highScore,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final percentage = totalQuestions == 0
        ? 0
        : (score / totalQuestions * 100).round();

    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    String message;

    if (percentage >= 80) {
      message = 'Excellent Work!';
    } else if (percentage >= 50) {
      message = 'Good Job!';
    } else {
      message = 'Keep Practicing!';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Results'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 15),

              const Icon(
                Icons.emoji_events_rounded,
                size: 95,
                color: Color(0xFFFFC857),
              ),

              const SizedBox(height: 15),

              Text(
                message,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: colors.onSurface,
                ),
              ),

              const SizedBox(height: 30),

              // Score card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: colors.primary,
                    width: 1.5,
                  ),
                ),

                child: Column(
                  children: [
                    Text(
                      'YOUR SCORE',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      '$score / $totalQuestions',
                      style: TextStyle(
                        fontSize: 46,
                        fontWeight: FontWeight.bold,
                        color: colors.primary,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      '$percentage%',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? const Color(0xFF6EE7B7)
                            : const Color(0xFF047857),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Your Final Percentage',
                      style: TextStyle(
                        fontSize: 15,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // High score card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFFFC857),
                    width: 1.5,
                  ),
                ),

                child: Column(
                  children: [
                    const Icon(
                      Icons.workspace_premium_rounded,
                      size: 40,
                      color: Color(0xFFFFC857),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'HIGH SCORE',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: colors.onSurfaceVariant,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '$highScore / $totalQuestions',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFFFB800),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Your personal best',
                      style: TextStyle(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const QuizScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'Restart Quiz',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Back to Welcome Screen'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
