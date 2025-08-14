import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/answer_option.dart';
import 'package:october_6/features/study_hall/data/models/quiz/quiz_model.dart';

class QuizQuestionListItem extends StatelessWidget {
  final QuizQuestion question;
  final int index;

  const QuizQuestionListItem({
    super.key,
    required this.question,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      buildWhen: (previous, current) => current is QuizQuestionUpdated,
      builder: (context, state) {
        final cubit = context.read<QuizCubit>();
        // Get the selected answer for the current question (if any).
        final int? selectedAnswer = cubit.selectedAnswers.length > index
            ? cubit.selectedAnswers[index]
            : null;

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
              6.verticalSpace,
              question.questionAnswers.isNotEmpty
                  ? ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: question.questionAnswers.length,
                      itemBuilder: (context, answerIndex) {
                        final bool isSelected = selectedAnswer == answerIndex;
                        return AnswerOption(
                          text:
                              question.questionAnswers[answerIndex].answerName,
                          isSelected: isSelected,
                          onTap: () {
                            cubit.selectAnswer(
                              questionIndex: index,
                              answerIndex: answerIndex,
                            );
                          },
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
    );
  }
}
