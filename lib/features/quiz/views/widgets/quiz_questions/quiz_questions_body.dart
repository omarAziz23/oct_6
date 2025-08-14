import 'package:flutter/material.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_question_header.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_question_list.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_questions_buttons.dart';

class QuizQuestionsBody extends StatelessWidget {
  const QuizQuestionsBody({super.key});


  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        QuizQuestionHeader(),
        QuizQuestionList(),
        QuizQuestionsButtons(),
      ],
    );
  }
}
