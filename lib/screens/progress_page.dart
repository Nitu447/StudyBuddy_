import 'package:flutter/material.dart';
import '../models/quiz_data.dart';

class ProgressPage extends StatelessWidget {
  static const routeName = '/progress';

  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    double progressPercent = QuizData.quizzesCompleted / QuizData.totalQuizzes;

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Your Quiz Progress', style: TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            LinearProgressIndicator(
              value: progressPercent,
              minHeight: 15,
              backgroundColor: Colors.grey[300],
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            Text(
              '${(progressPercent * 100).toInt()}% Completed',
              style: const TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}
