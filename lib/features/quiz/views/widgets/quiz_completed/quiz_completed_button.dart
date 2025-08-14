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

class QuizCompletedButton extends StatelessWidget {
  const QuizCompletedButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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
        16.verticalSpace,
        GestureDetector(
          onTap: () {
            final QuizCubit cubit = context.read<QuizCubit>();
            context.pushReplacementNamed(
              Routes.quizAnswers,
              arguments: cubit,
            );
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 23.5.w, vertical: 20.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: AppColors.greenBrand,
              ),
            ),
            child: Center(
              child: Text(
                'عرض الاجابات الصحيحة',
                style: TextStyles.styleH1Bold16(
                  context,
                  color: AppColors.greenBrand,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
