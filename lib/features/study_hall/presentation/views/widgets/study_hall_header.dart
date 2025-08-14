import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lecture_completion_percentage.dart';

class StudyHallAppBar extends StatelessWidget {
  const StudyHallAppBar({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 16.h,
        left: 16.w,
        right: 16.w,
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.arrow_back_rounded,
                  color: DynamicColors.icon(context),
                  size: 24.r,
                ),
                8.horizontalSpace,
                Expanded(
                  child: Text(
                    title,
                    style: TextStyles.styleH1Bold16(context),
                  ),
                ),
              ],
            ),
          ),
          4.verticalSpace,
          if (context.watch<StudyHallCubit>().selectedStudyHallTab == 0)
            const LectureCompletionPercentage()
        ],
      ),
    );
  }
}

