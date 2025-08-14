import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_completed/quiz_completed_body.dart';

class QuizCompletedView extends StatelessWidget {
  const QuizCompletedView({super.key, required this.quizCubit});

  final QuizCubit quizCubit;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: quizCubit,
      child: Scaffold(
        backgroundColor: DynamicColors.backgroundCard(context),
        appBar: const CustomAppBar(
          title: 'الكويزات',
        ),
        body: const QuizCompletedBody(),
      ),
    );
  }
}
