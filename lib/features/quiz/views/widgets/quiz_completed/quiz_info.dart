import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';

class QuizInfo extends StatelessWidget {
  const QuizInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final QuizCubit cubit = context.read<QuizCubit>();
    return Column(
      children: [
        Text(
          cubit.quiz.quizName,
          style: TextStyles.styleH1Bold16(context),
        ),
        4.verticalSpace,
        Row(
          spacing: 4.w,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'تاريخ الاضافة : 2025-02-01',
              style: TextStyles.styleSubtitleMedium12(
                context,
                color: AppColors.disabled,
              ),
            ),
            CircleAvatar(
              radius: 2.r,
              backgroundColor: DynamicColors.borderMediumGrey(context),
            ),
            Text(
              'رقم الكويز : #${cubit.quiz.quizId}',
              style: TextStyles.styleSubtitleMedium12(
                context,
                color: AppColors.disabled,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
