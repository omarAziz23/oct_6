import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/core/widgets/no_result.dart';
import 'package:october_6/features/my_courses/data/model/enrollment_course_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/enroll_courses/my_courses_list/enroll_courses_list_view.dart';

class EnrollCoursesListBlocBuilder extends StatelessWidget {
  const EnrollCoursesListBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCoursesCubit, MyCoursesState>(
      builder: (context, state) {
        switch (state) {
          case EnrollmentCoursesLoading():
            return _buildLoading();
          case EnrollmentCoursesSuccess():
            return _buildSuccess(context);
          case EnrollmentCoursesPaginationLoading():
            return _buildSuccess(context);
          case EnrollmentCoursesFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      separatorBuilder: (context, index) => 8.verticalSpace,
      itemCount: 10,
      itemBuilder: (context, index) {
        return AppShimmer(
          baseColor: DynamicColors.border(context),
          highlightColor: DynamicColors.background(context),
          borderRadius: BorderRadius.circular(8.r),
          height: 110.h,
        );
      },
    );
  }

  Widget _buildSuccess(BuildContext context) {
    final List<EnrollmentCourseModel> courses = context.read<MyCoursesCubit>().enrollmentList;
    if (courses.isNotEmpty) {
      return EnrollCoursesListView(
        courses: courses,
      );
    }
    return const Center(child: NoResult(title: 'لا توجد مقررات'));
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
      ),
    );
  }
}
