import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class LectureCompletionPercentage extends StatelessWidget {
  const LectureCompletionPercentage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      buildWhen: (previous, current) =>
          current is LecturesLoading ||
          current is LecturesSuccess ||
          current is LecturesFailure,
      builder: (context, state) {
        switch (state) {
          case LecturesLoading():
            return const SizedBox.shrink();
          case LecturesSuccess():
            final lecturePercentage = context.watch<StudyHallCubit>().lectureStepPercentage;
            return Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: DynamicColors.border(context),
                ),
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.all(8.r),
              child: Row(
                children: [
                  SvgPicture.asset(
                    AppSvgs.chartSquare,
                    colorFilter: ColorFilter.mode(
                      DynamicColors.icon(context),
                      BlendMode.srcIn,
                    ),
                  ),
                  8.horizontalSpace,
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'مستوي التقدم',
                              style: TextStyles.styleH1Bold16(context),
                            ),
                            Text(
                              '${(lecturePercentage * 100).round()}%',
                              style: TextStyles.styleH1Bold16(
                                context,
                                color: AppColors.greenBrand,
                              ),
                            ),
                          ],
                        ),
                        8.verticalSpace,
                        LinearPercentIndicator(
                          animation: true,
                          animationDuration: 350,
                          animateFromLastPercent: true,
                          barRadius: Radius.circular(4.r),
                          lineHeight: 3.h,
                          percent: lecturePercentage,
                          progressColor: AppColors.greenBrand,
                          backgroundColor: DynamicColors.borderMediumGrey(context),
                          padding: EdgeInsets.zero,
                          isRTL: true,
                        )
                      ],
                    ),
                  )
                ],
              ),
            );
          case LecturesFailure():
            return const SizedBox.shrink();
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }
}
