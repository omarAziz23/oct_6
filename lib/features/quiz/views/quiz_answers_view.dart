import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_answers/quiz_answers_body.dart';

class QuizAnswersView extends StatelessWidget {
  const QuizAnswersView({super.key, required this.quizCubit});

  final QuizCubit quizCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: quizCubit,
      child: const Scaffold(
        appBar: CustomAppBar(title: 'الكويزات'),
        body: QuizAnswersBody(),
      ),
    );
  }
}
