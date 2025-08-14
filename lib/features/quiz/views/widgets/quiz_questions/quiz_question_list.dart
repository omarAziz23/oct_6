import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_question_list_item.dart';

class QuizQuestionList extends StatelessWidget {
  const QuizQuestionList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      buildWhen: (previous, current) => current is QuizQuestionPaginationSuccess,
      builder: (context, state) {
        if (state is QuizQuestionPaginationSuccess) {
          return Expanded(
            child: ListView.separated(
              itemCount: state.questions.length,
              padding: EdgeInsets.symmetric(vertical: 2.h),
              separatorBuilder: (_, __) => 2.verticalSpace,
              itemBuilder: (context, index) {
                return QuizQuestionListItem(
                  index: state.startingIndex + index,
                  question: state.questions[index],
                );
              },
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}
