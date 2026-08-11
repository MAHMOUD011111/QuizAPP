import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/quiz_cubit.dart';
import '../cubit/quiz_state.dart';
import '../widgets/option_tile.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuizCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Quiz')),
      body: BlocBuilder<QuizCubit, QuizState>(
        builder: (context, state) {
          final question = cubit.questions[state.currentIndex];
          final total = cubit.questions.length;
          final answered = state.status != AnswerStatus.unanswered;

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
                Text(
                  'Question ${state.currentIndex + 1} / $total',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Text(
                  question.text,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),

                    // 2.2 Answer options
    Column(
      children: [
        Row(
          children: [
            Expanded(
              child: OptionTile(
                text: question.options[0],
                index: 0,
                correctIndex: question.correctIndex,
                selectedIndex: state.selectedOptionIndex,
                status: state.status,
                onTap: () => cubit.selectAnswer(0),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: OptionTile(
                text: question.options[1],
                index: 1,
                correctIndex: question.correctIndex,
                selectedIndex: state.selectedOptionIndex,
                status: state.status,
                onTap: () => cubit.selectAnswer(1),
              ),
            ),
          ],
        ),

    const SizedBox(height: 10),

    Row(
      children: [
        Expanded(
          child: OptionTile(
            text: question.options[2],
            index: 2,
            correctIndex: question.correctIndex,
            selectedIndex: state.selectedOptionIndex,
            status: state.status,
            onTap: () => cubit.selectAnswer(2),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: OptionTile(
            text: question.options[3],
            index: 3,
            correctIndex: question.correctIndex,
            selectedIndex: state.selectedOptionIndex,
            status: state.status,
            onTap: () => cubit.selectAnswer(3),
          ),
        ),
      ],
    ),
  ],
),
                const SizedBox(height: 16),

               
                if (answered)
                  Text(
                    state.status == AnswerStatus.correct
                        ? 'Correct'
                        : 'Wrong',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: state.status == AnswerStatus.correct
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),

                const Spacer(),

                
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: answered ? cubit.nextQuestion : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      state.currentIndex == total - 1
                          ? 'Finish'
                          : 'Next Question',
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
