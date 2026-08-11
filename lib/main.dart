import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/quiz_cubit.dart';
import 'cubit/quiz_state.dart';
import 'models/question.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
 const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
    

        scaffoldBackgroundColor: const Color.fromARGB(255, 183, 183, 183),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff1C1C1C),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),

      home: BlocProvider(
        create: (_) => QuizCubit(questions: quizQuestions),
        child: const QuizFlow(),
      ),
    );
  }
}


class QuizFlow extends StatelessWidget {
  const QuizFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        if (state.isFinished) {
          return ResultScreen(
            score: state.score,
            total: context.read<QuizCubit>().questions.length,
          );
        }
        return const QuizScreen();
      }, 
    );
  }
}
