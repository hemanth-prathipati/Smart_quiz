
import '../models/question.dart';
final List<Question> quizQuestions = [
  Question(
    questionText: 'Which programming language is used by Flutter?',
    options: ['Java', 'Dart', 'Python', 'C++'],
    correctAnswerIndex: 1,
    explanation: 'Flutter uses Dart to build applications.',
    difficulty: 'Easy',
  ),

  Question(
    questionText: 'Which keyword is used to declare a variable that cannot be reassigned in Dart?',
    options: ['var', 'dynamic', 'final', 'void'],
    correctAnswerIndex: 2,
    explanation: 'The final keyword allows a variable to be assigned only once.',
    difficulty: 'Easy',
  ),

  Question(
    questionText: 'Which function is the entry point of a Dart application?',
    options: ['start()', 'run()', 'main()', 'init()'],
    correctAnswerIndex: 2,
    explanation: 'Execution of a Dart application starts from the main() function.',
    difficulty: 'Easy',
  ),

  Question(
    questionText: 'Which widget is used to arrange children vertically in Flutter?',
    options: ['Row', 'Column', 'Stack', 'Container'],
    correctAnswerIndex: 1,
    explanation: 'Column arranges its children vertically.',
    difficulty: 'Easy',
  ),

  Question(
    questionText: 'Which widget is used to arrange children horizontally?',
    options: ['Column', 'Scaffold', 'Row', 'Center'],
    correctAnswerIndex: 2,
    explanation: 'Row arranges its children horizontally.',
    difficulty: 'Easy',
  ),

  Question(
    questionText: 'What is the purpose of the setState() method?',
    options: [
      'To delete a widget',
      'To update the UI after changing state',
      'To create a new project',
      'To close the application',
    ],
    correctAnswerIndex: 1,
    explanation: 'setState() tells Flutter to rebuild the relevant widget after state changes.',
    difficulty: 'Medium',
  ),

  Question(
    questionText: 'Which widget provides the basic Material Design page structure?',
    options: ['Scaffold', 'Text', 'Icon', 'Padding'],
    correctAnswerIndex: 0,
    explanation: 'Scaffold provides common page structure such as app bar and body.',
    difficulty: 'Easy',
  ),

  Question(
    questionText: 'Which widget is suitable for displaying a scrollable list of items?',
    options: ['Center', 'ListView', 'Container', 'SizedBox'],
    correctAnswerIndex: 1,
    explanation: 'ListView displays items in a scrollable list.',
    difficulty: 'Medium',
  ),

  Question(
    questionText: 'What does the const keyword mean in Dart?',
    options: [
      'Creates a variable that can change',
      'Creates a compile-time constant',
      'Deletes a variable',
      'Creates a loop',
    ],
    correctAnswerIndex: 1,
    explanation: 'const is used for values known at compile time.',
    difficulty: 'Medium',
  ),

  Question(
    questionText: 'Which method is commonly used to start a Flutter application?',
    options: [
      'runApp()',
      'startApp()',
      'buildApp()',
      'openApp()',
    ],
    correctAnswerIndex: 0,
    explanation: 'runApp() attaches the given root widget to the screen.',
    difficulty: 'Medium',
  ),
];
