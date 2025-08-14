import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';

import 'quiz_answered_option.dart';

class AnsweredQuizQuestionsList extends StatelessWidget {
  const AnsweredQuizQuestionsList({super.key});

  @override
  Widget build(BuildContext context) {
    final QuizCubit cubit = context.read<QuizCubit>();
    final List<QuizQuestion> quizQuestions = cubit.quiz.quizQuestions;
    final List<int?> answersSelected = cubit.selectedAnswers;
    return Expanded(
      child: ListView.separated(
        itemCount: quizQuestions.length,
        padding: EdgeInsets.symmetric(vertical: 2.h),
        separatorBuilder: (_, __) => 2.verticalSpace,
        itemBuilder: (context, index) {
          final QuizQuestion question = quizQuestions[index];
          final int? selectedAnswer = index < answersSelected.length ? answersSelected[index] : null;
          return Container(
            padding: EdgeInsets.all(16.r),
            decoration: BoxDecoration(
              color: DynamicColors.backgroundCard(context),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${index + 1} - ${question.questionName}',
                  style: TextStyles.styleH1Bold16(context),
                ),
                8.verticalSpace,
                question.questionAnswers.isNotEmpty
                    ? ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: question.questionAnswers.length,
                        itemBuilder: (context, answerIndex) {
                          return QuizAnsweredOption(
                            answer: question.questionAnswers[answerIndex].answerName,
                            isUserSelected: selectedAnswer == answerIndex,
                            isCorrectOption: question.questionAnswers[answerIndex].isTrue,
                          );
                        },
                      )
                    : Text(
                      'لا توجد اسألة متاحة',
                      style: TextStyles.styleH1Bold14(
                        context,
                        color: DynamicColors.textParagraph(context),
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
