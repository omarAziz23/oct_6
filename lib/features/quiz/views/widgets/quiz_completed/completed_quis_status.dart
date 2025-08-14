import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/quiz/views/manager/quiz_cubit/quiz_cubit.dart';

class CompletedQuizStatus extends StatelessWidget {
  const CompletedQuizStatus({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final QuizCubit cubit = context.read<QuizCubit>();
    return Column(
      children: [
        Lottie.asset(
          AppLotties.success,
          width: 137.w,
          height: 137.h,
          repeat: false,
        ),
        Text(
          'تم انهاء الكويز بنجاح',
          style: TextStyles.styleH1Bold24(
            context,
            color: AppColors.greenBrand,
          ),
        ),
        8.verticalSpace,
        Text(
          cubit.calculateQuizPercentage() >= 50
              ? 'نجاح'
              : 'حاول مرة اخرى او اعرض الاجابات الصحيحة لاعادة الكويز',
          style: TextStyles.styleH1Bold14(
            context,
            color: AppColors.disabled,
          ),
        ),
      ],
    );
  }
}
