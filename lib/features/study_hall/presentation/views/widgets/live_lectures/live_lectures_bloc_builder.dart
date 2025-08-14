import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/study_hall/data/models/tabs/meeting_model.dart';
import 'package:october_6/features/study_hall/presentation/manager/study_hall_cubit/study_hall_cubit.dart';
import 'package:october_6/features/study_hall/presentation/views/widgets/live_lectures/live_lectures.dart';

class LiveLecturesBlocBuilder extends StatelessWidget {
  const LiveLecturesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StudyHallCubit, StudyHallState>(
      builder: (context, state) {
        switch (state) {
          case MeetingsLoading():
            return _buildLoading();
          case MeetingsSuccess():
            return _buildSuccess(context, state.meetings);
          case MeetingsFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return _buildPlaceholder(context);
        }
      },
    );
  }

  Widget _buildLoading() {
    return SliverPadding(
      padding: EdgeInsets.all(
        16.r,
      ),
      sliver: SliverList.separated(
        itemBuilder: (context, index) {
          return AppShimmer(
            height: 70.h,
            borderRadius: BorderRadius.circular(8.r),
          );
        },
        separatorBuilder: (context, index) => 8.verticalSpace,
        itemCount: 16,
      ),
    );
  }

  Widget _buildSuccess(BuildContext context, List<MeetingModel> lectures) {
    return lectures.isNotEmpty
        ? LiveLectures(meetings: lectures)
        : SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'لا يوجد محاضرات',
                style: TextStyles.styleH1Bold16(context),
                textAlign: TextAlign.center,
              ),
            ),
          );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Text(
          'حدث خطأ غير معروف',
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
