import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lecture_media_navigation_button.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/lectures/lecture_media_switch_button.dart';

class LecturesBottomNavBar extends StatelessWidget {
  const LecturesBottomNavBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final StudyHallCubit cubit = context.read<StudyHallCubit>();
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      buildWhen: (previous, current) => current is LecturesLoading || current is LecturesSuccess || current is LecturesFailure,
      builder: (context, state) {
        if (state is LecturesSuccess && context.watch<StudyHallCubit>().selectedStudyHallTab == 0) {
          return Container(
            padding: EdgeInsets.all(16.r),
            color: DynamicColors.backgroundCard(context),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  spacing: 16.w,
                  children: [
                    LectureMediaNavigationButton(
                      svg: AppSvgs.arrowRight,
                      onTap: () => cubit.decrementLectureStepActiveIndex(),
                    ),
                    LectureMediaNavigationButton(
                      svg: AppSvgs.arrowLeft,
                      onTap: () => cubit.incrementLectureStepActiveIndex(),
                    ),
                  ],
                ),
                BlocBuilder<StudyHallCubit, StudyHallState>(
                  builder: (context, state) {
                    final lectureMedia = cubit.lectures[cubit.lectureStepActiveIndex].lectureMedia[0];
                    if (lectureMedia.media != null && lectureMedia.videoUrl != null) {
                      return const LectureMediaSwitchButton();
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
              ],
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
