/// A single multiple-choice quiz question.
class Question {
  final String text;
  final List<String> options;
  final int correctIndex;

  const Question({
    required this.text,
    required this.options,
    required this.correctIndex,
  });
}


const List<Question> quizQuestions = [
Question(
  text: 'Which widget is used to arrange widgets vertically?',
  options: ['Row', 'Column', 'Stack', 'ListView'],
  correctIndex: 1,
),

Question(
  text: 'Which widget is commonly used to create a button in Flutter?',
  options: [
    'TextButton',
    'Container',
    'Scaffold',
    'Padding',
  ],
  correctIndex: 0,
),

Question(
  text: 'Which widget allows placing one widget inside another?',
  options: [
    'Container',
    'Column',
    'ListView',
    'GridView',
  ],
  correctIndex: 0,
),

Question(
  text: 'Which widget is typically used as the root of a Flutter page?',
  options: [
    'Scaffold',
    'Row',
    'Icon',
    'Text',
  ],
  correctIndex: 0,
),
];
