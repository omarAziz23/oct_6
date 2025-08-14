import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_course_model.dart';
import 'package:october_6/features/store/presentation/manager/recent_courses_cubit/recent_courses_cubit.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/newly_added/newly_added_list_view.dart';

class NewlyAddedBlocBuilder extends StatelessWidget {
  const NewlyAddedBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecentCoursesCubit, RecentCoursesState>(
      builder: (context, state) {
        switch (state) {
          case RecentCoursesLoading():
            return buildLoading(context);
          case RecentCoursesPaginationLoading():
            return buildSuccess(context);
          case RecentCoursesSuccess():
            return buildSuccess(context);
          case RecentCoursesFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildSuccess(BuildContext context) {
    final RecentCoursesCubit cubit = context.read<RecentCoursesCubit>();
    final List<RecentCourseModel> recentCourses = cubit.recentCourses;
    return recentCourses.isNotEmpty
        ? NewlyAddedListView(
            recentCourses: recentCourses,
          )
        : buildFailure(context, 'لا يوجد كورسات مضافة حديثا');
  }

  Widget buildLoading(BuildContext context) {
    return SizedBox(
      height: 412.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return AppShimmer(
            isOnSurface: true,
            borderRadius: BorderRadius.circular(16.r),
            width: 290.w,
          );
        },
        separatorBuilder: (_, __) => 8.horizontalSpace,
        itemCount: 5,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 350.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
