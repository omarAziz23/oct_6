import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_grid/category_courses_grid_view.dart';

class CategoryCoursesGridBlocBuilder extends StatelessWidget {
  const CategoryCoursesGridBlocBuilder({super.key});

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
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8.h,
        crossAxisSpacing: 8.w,
        childAspectRatio: 176.5.w / 240.75.h,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
        horizontal: 16.w,
      ),
      itemCount: 8,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return AppShimmer(
          baseColor: DynamicColors.border(context),
          highlightColor: DynamicColors.background(context),
          borderRadius: BorderRadius.circular(8.r),
        );
      },
    );
  }

  Widget _buildSuccess(BuildContext context, final List<CategoryCourse> categoryCourses) {
    if (categoryCourses.isNotEmpty) {
      return CategoryCoursesGridView(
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
