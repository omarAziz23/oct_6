import 'package:flutter/material.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_answers/quiz_answers_buttons.dart';

import 'answered_quiz_question_list.dart';

class QuizAnswersBody extends StatelessWidget {
  const QuizAnswersBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        AnsweredQuizQuestionsList(),
        QuizAnswersButtons(),
      ],
    );
  }
}
