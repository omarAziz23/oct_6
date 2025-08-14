import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/data/models/tabs/lectures_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';

class LecturesTimeLine extends StatelessWidget {
  const LecturesTimeLine({
    super.key,
    required this.lectures,
  });

  final List<LectureModel> lectures;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      buildWhen: (previous, current) => current is LectureStepUpdated,
      builder: (context, state) {
        return SizedBox(
          height: 75.h,
          child: ListView.builder(
            itemCount: lectures.length,
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemBuilder: (context, index) {
              final int activeIndex = context.watch<StudyHallCubit>().lectureStepActiveIndex;
              final int lastIndex = lectures.length - 1;

              // choose the dot widget
              Widget stepWidget;
              if (index < activeIndex) {
                stepWidget = const PastStep();
              } else if (index == activeIndex) {
                stepWidget = const ActiveStep();
              } else {
                stepWidget = const UpComingStep();
              }

              // hide only the very first left connector
              final bool hideLeft = index == 0;
              final Color leftColor = hideLeft ? Colors.transparent : (index <= activeIndex ? AppColors.greenBrand : DynamicColors.borderDarkGrey(context));

              // hide the right connector only on the last step
              final bool hideRight = index == lastIndex;
              final Color rightColor = hideRight ? Colors.transparent : (index < activeIndex ? AppColors.greenBrand : DynamicColors.borderDarkGrey(context));

              return SizedBox(
                width: 135.w,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: hideLeft ? 0.h : 2.h,
                            color: leftColor,
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: stepWidget,
                        ),
                        Expanded(
                          child: Container(
                            height: hideRight ? 0.h : 2.h,
                            color: rightColor,
                          ),
                        ),
                      ],
                    ),
                    6.verticalSpace,
                    LectureStepText(
                      text: '${index + 1}- ${lectures[index].lectureName}',
                      isActive: index == activeIndex,
                      isPast: index < activeIndex,
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}

/// A custom widget to handle the lecture step text with proper styling,
/// wrapping, and overflow behavior.
class LectureStepText extends StatelessWidget {
  final String text;
  final bool isActive;
  final bool isPast;

  const LectureStepText({
    super.key,
    required this.text,
    required this.isActive,
    required this.isPast,
  });

  @override
  Widget build(BuildContext context) {
    TextStyle baseStyle = TextStyles.styleParagraphMedium10(context);

    if (isPast) {
      return Text(
        text,
        style: baseStyle,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    } else if (isActive) {
      return GradientText(
        text,
        colors: AppColors.gradientColors,
        style: baseStyle,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    } else {
      return Text(
        text,
        style: baseStyle.copyWith(color: AppColors.disabled),
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      );
    }
  }
}

class PastStep extends StatelessWidget {
  const PastStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 23.w,
      height: 23.w,
      padding: EdgeInsets.all(4.r),
      decoration: const BoxDecoration(
        gradient: AppColors.appGradient,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.check,
        color: AppColors.textWhite,
        size: 14.w,
      ),
    );
  }
}

class ActiveStep extends StatelessWidget {
  const ActiveStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 23.w,
      height: 23.w,
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: DynamicColors.background(context),
        shape: BoxShape.circle,
        border: GradientBoxBorder(
          gradient: AppColors.appGradient,
          width: 1.5.w,
        ),
      ),
      child: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.appGradient,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class UpComingStep extends StatelessWidget {
  const UpComingStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 23.w,
      height: 23.w,
      padding: EdgeInsets.all(6.r),
      decoration: BoxDecoration(
        color: DynamicColors.background(context),
        shape: BoxShape.circle,
        border: Border.all(
          color: DynamicColors.borderDarkGrey(context),
        ),
      ),
    );
  }
}
