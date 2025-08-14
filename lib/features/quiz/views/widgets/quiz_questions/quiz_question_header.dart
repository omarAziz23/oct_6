import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_question_timer.dart';

class QuizQuestionHeader extends StatelessWidget {
  const QuizQuestionHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      padding: EdgeInsets.only(
        right: 16.w,
        top: 16.h,
        bottom: 16.h,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Row(
              children: [
                Icon(
                  Icons.arrow_back_rounded,
                  color: DynamicColors.icon(context),
                  size: 24.r,
                ),
                8.horizontalSpace,
                Text(
                  'الكويزات',
                  style: TextStyles.styleH1Bold16(context),
                ),
              ],
            ),
          ),
          Row(
            spacing: 8.w,
            children: [
              BlocBuilder<QuizCubit, QuizState>(
                buildWhen: (previous, current) => current is QuizQuestionUpdated,
                builder: (context, state) {
                  final cubit = context.read<QuizCubit>();

                  return Text(
                    '${cubit.selectedAnswers.where((answer) => answer != null).length} \\ ${cubit.quiz.quizQuestions.length}',
                    style: TextStyles.styleH1Bold14(
                      context,
                      color: AppColors.greenBrand,
                    ),
                    textDirection: TextDirection.ltr,
                  );
                },
              ),
              SizedBox(
                height: 16.h,
                child: SvgPicture.asset(
                  AppSvgs.checkMark,
                ),
              ),
              Container(
                height: 20,
                width: 1,
                decoration: BoxDecoration(
                  color: DynamicColors.borderMediumGrey(context),
                ),
              ),
              const QuizQuestionTimer()
            ],
          ),
        ],
      ),
    );
  }
}

