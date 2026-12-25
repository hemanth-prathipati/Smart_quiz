
import 'package:flutter/material.dart';
import 'screens/quiz_screen.dart';

// Shared theme setting
final ValueNotifier<ThemeMode> appThemeMode =
    ValueNotifier(ThemeMode.dark);

void main() {
  runApp(const SmartQuizApp());
}

class SmartQuizApp extends StatelessWidget {
  const SmartQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: appThemeMode,
      builder: (context, currentMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Smart Quiz',
          themeMode: currentMode,

          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF8B5CF6),
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF5F3FF),
          ),

          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF8B5CF6),
              brightness: Brightness.dark,
            ),
            scaffoldBackgroundColor: const Color(0xFF0B1020),
          ),

          home: const WelcomeScreen(),
        );
      },
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: appThemeMode,
      builder: (context, currentMode, child) {
        final isDark = currentMode == ThemeMode.dark;

        return Scaffold(
          body: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [
                        const Color(0xFF15132D),
                        const Color(0xFF0B1020),
                      ]
                    : [
                        const Color(0xFFEDE9FE),
                        const Color(0xFFF5F3FF),
                      ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),

            child: SafeArea(
              child: Stack(
                children: [
                  // Theme toggle button
                  Positioned(
                    top: 8,
                    right: 12,
                    child: IconButton(
                      icon: Icon(
                        isDark
                            ? Icons.light_mode
                            : Icons.dark_mode,
                        size: 28,
                        color: isDark
                            ? Colors.white
                            : const Color(0xFF25164A),
                      ),
                      tooltip: 'Switch theme',
                      onPressed: () {
                        appThemeMode.value = isDark
                            ? ThemeMode.light
                            : ThemeMode.dark;
                      },
                    ),
                  ),

                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.quiz_rounded,
                            size: 110,
                            color: Color(0xFF9B7BFF),
                          ),

                          const SizedBox(height: 25),

                          Text(
                            'Smart Quiz',
                            style: TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF171329),
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            'Challenge your mind.\nImprove your knowledge.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              color: isDark
                                  ? Colors.white70
                                  : const Color(0xFF51466B),
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 45),

                          SizedBox(
                            width: 220,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const QuizScreen(),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color(0xFF8B5CF6),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(15),
                                ),
                              ),
                              child: const Text(
                                'Get Started',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
