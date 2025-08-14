import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/quiz_args_model.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';
import 'package:october_6/features/quiz/views/widgets/quiz_questions/quiz_question_nav_button.dart';

class QuizAnswersButtons extends StatelessWidget {
  const QuizAnswersButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final QuizCubit cubit = context.read<QuizCubit>();
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      padding: EdgeInsets.all(16.r),
      child: Row(
        children: [
          AppButton(
            onTap: () {
              final QuizCubit quizCubit = context.read<QuizCubit>();
              context.pushReplacementNamed(
                Routes.quizQuestions,
                arguments: QuizArgsModel(
                  quiz: quizCubit.quiz,
                  studyHallCubit: quizCubit.studyHallCubit,
                ),
              );
            },
            height: 64.h,
            titleWidget: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(AppSvgs.reload),
                8.horizontalSpace,
                Text(
                  'اعادة الكويز',
                  style: TextStyles.styleH1Bold16(
                    context,
                    color: AppColors.textWhite,
                  ),
                )
              ],
            ),
          ),
          const Spacer(),
          QuizQuestionPaginationButton(
            onTap: () {},
            icon: AppSvgs.arrowRight,
          ),
          10.horizontalSpace,
          Row(
            children: [
              Text(
                ' / ${cubit.totalPages}',
                style: TextStyles.styleH1Bold16(
                  context,
                  color: AppColors.disabled,
                ),
                textDirection: TextDirection.ltr,
              ),
              Text(
                '${cubit.quizQuestionCurrentPage + 1}',
                style: TextStyles.styleH1Bold16(context),
                textDirection: TextDirection.ltr,
              ),
            ],
          ),
          10.horizontalSpace,
          QuizQuestionPaginationButton(
            onTap: () {
              context.read<QuizCubit>().previousPage();
            },
            icon: AppSvgs.arrowLeft,
            isDisabled: context.read<QuizCubit>().quizQuestionCurrentPage == 0,
          )
        ],
      ),
    );
  }
}
