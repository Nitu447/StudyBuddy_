import 'package:flutter/material.dart';
import '../models/quiz_data.dart';

class QuizPage extends StatefulWidget {
  static const routeName = '/quiz';

  const QuizPage({super.key});

  @override
  _QuizPageState createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is Flutter?',
      'options': [
        'A programming language',
        'A mobile SDK',
        'A database',
        'A browser',
      ],
      'answer': 'A mobile SDK',
    },
    {
      'question': 'Which language is used by Flutter?',
      'options': ['Java', 'C++', 'Dart', 'Python'],
      'answer': 'Dart',
    },
    {
      'question': 'Widgets in Flutter are?',
      'options': ['Immutable', 'Mutable', 'Optional', 'Dynamic'],
      'answer': 'Immutable',
    },
  ];

  void _checkAnswer(String selectedOption) {
    if (selectedOption == _questions[_currentQuestionIndex]['answer']) {
      _score++;
    }

    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      QuizData.totalQuizzes = _questions.length;
      QuizData.quizzesCompleted = _score;

      _showResult();
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Quiz Completed!'),
        content: Text(
          'You answered $_score out of ${_questions.length} correctly.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQ = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Question ${_currentQuestionIndex + 1}/${_questions.length}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(currentQ['question'], style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 24),
            ...currentQ['options'].map<Widget>((option) {
              return Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  onPressed: () => _checkAnswer(option),
                  child: Text(option),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
