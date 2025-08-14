import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_list/category_courses_list_view.dart';

class CategoryCoursesListBlocBuilder extends StatelessWidget {
  const CategoryCoursesListBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryTermCubit, CategoryTermState>(
      builder: (context, state) {
        switch (state) {
          case CoursesLoading():
            return _buildLoading();
          case CoursesSuccess():
            return _buildSuccess(context, state.courses);
          case CoursesFailure():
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

  Widget _buildSuccess(BuildContext context, final List<CategoryCourse> categoryCourses) {
    if (categoryCourses.isNotEmpty) {
      return CategoryCoursesListView(
        categoryCourses: categoryCourses,
      );
    }
    return Center(
      child: Text(
        'لا يوجد كورسات',
        style: TextStyles.styleH1Bold16(context),
      ),
    );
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
