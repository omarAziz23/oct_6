import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';

class QuizQuestionTimer extends StatelessWidget {
  const QuizQuestionTimer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      buildWhen: (previous, current) => current is QuizTimerUpdated,
      builder: (context, state) {
        if (state is QuizTimerUpdated) {
          return SizedBox(
            width: 106.w,
            child: Text(
              '${state.formattedTime} دقيقة',
              style: TextStyles.styleH1Bold16(
                context,
                color: DynamicColors.textParagraph(context),
              ),
            ),
          );
        }
        return SizedBox(
          width: 106.w,
          child: Text(
            '00:00 دقيقة',
            style: TextStyles.styleH1Bold16(
              context,
              color: DynamicColors.textParagraph(context),
            ),
          ),
        );
      },
    );
  }
}
