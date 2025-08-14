import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/di/service_locator.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_questions_body.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';

class QuizQuestionsView extends StatelessWidget {
  const QuizQuestionsView({
    super.key,
    required this.quiz,
    required this.studyHallCubit,
  });

  final QuizModel quiz;
  final StudyHallCubit studyHallCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt.get<QuizCubit>(
        param1: quiz,
        param2: studyHallCubit,
      )..startTimer(allowedTimeInMinutes: quiz.quizTimeMin),
      child: const Scaffold(
        body: SafeArea(
          child: QuizQuestionsBody(),
        ),
      ),
    );
  }
}
