import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/quiz_cubit.dart';

class ResultScreen extends StatelessWidget {
  final int score;
  final int total;

  const ResultScreen({super.key, required this.score, required this.total});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Complete')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
                      Icon(
                      score >= 3
                          ? Icons.check_circle
                          : Icons.cancel,
                      size: 72,
                      color: score >= 3
                          ? const Color.fromARGB(255, 55, 255, 0)
                          : Colors.red,
                    ),
                  const SizedBox(height: 16),
                 Text(
                  textAlign: TextAlign.center,
score >= 3 ? "SUCCESS" : "The Summer Course Welcomes You",
  style: TextStyle(
    
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: score >= 3
        ? const Color.fromARGB(255, 0, 255, 4)
        : const Color.fromARGB(255, 254, 17, 0),
  ),
),
              const SizedBox(height: 8),
              Text(
                '$score / $total',
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: cubit.resetQuiz,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('Reset Quiz'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
