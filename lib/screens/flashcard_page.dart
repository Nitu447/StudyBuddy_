import 'package:flutter/material.dart';

class FlashcardPage extends StatefulWidget {
  static const routeName = '/flashcard';

  const FlashcardPage({super.key});

  @override
  State<FlashcardPage> createState() => _FlashcardPageState();
}

class _FlashcardPageState extends State<FlashcardPage> {
  int _currentIndex = 0;
  final List<Map<String, String>> _flashcards = [
    {'question': 'What is Flutter?', 'answer': 'A UI toolkit by Google'},
    {'question': 'Dart is a __ language', 'answer': 'Programming'},
    {
      'question': 'StatefulWidget vs StatelessWidget?',
      'answer': 'StatefulWidget has state',
    },
  ];

  bool _showAnswer = false;

  void _nextCard() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _flashcards.length;
      _showAnswer = false;
    });
  }

  void _toggleAnswer() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  @override
  Widget build(BuildContext context) {
    final card = _flashcards[_currentIndex];
    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(card['question']!, style: const TextStyle(fontSize: 22)),
              const SizedBox(height: 20),
              if (_showAnswer)
                Text(
                  card['answer']!,
                  style: const TextStyle(fontSize: 20, color: Colors.teal),
                ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _toggleAnswer,
                child: Text(_showAnswer ? 'Hide Answer' : 'Show Answer'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _nextCard,
                child: const Text('Next Card'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
