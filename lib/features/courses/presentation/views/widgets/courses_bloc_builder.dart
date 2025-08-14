import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/core/widgets/app_title_texts.dart';
import 'package:october_6/features/courses/presentation/manager/courses/courses_cubit.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_grid_view.dart';
import 'package:sliver_tools/sliver_tools.dart';

class CoursesBlocBuilder extends StatelessWidget {
  const CoursesBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      buildWhen: (previous, current) =>
          current is CourseCategorySuccess || current is CourseCategoryFailure || current is CourseCategoryLoading,
      builder: (context, state) {
        return switch (state) {
          CourseCategoryLoading() => _buildLoading(),
          CourseCategorySuccess() => _buildSuccess(state.courseCategories),
          CourseCategoryFailure() => _buildFailure(context, state.errorMessage),
          _ => const SizedBox.shrink(),
        };
      },
    );
  }

  Widget _buildLoading() {
    return SliverPadding(
      padding: EdgeInsets.all(16.r),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16.h,
          crossAxisSpacing: 18.w,
          childAspectRatio: 172.5.w / 304.h,
        ),
        delegate: SliverChildBuilderDelegate(
          (BuildContext context, int index) {
            return Column(
              spacing: 8.h,
              children: [
                AppShimmer(
                  height: 250.h,
                  borderRadius: BorderRadius.circular(29.r),
                  isOnSurface: true,
                ),
                Expanded(
                  child: Column(
                    spacing: 8.h,
                    children: [
                      AppShimmer(
                        height: 6.h,
                        width: 140.w,
                        borderRadius: BorderRadius.circular(29.r),
                        isOnSurface: true,
                      ),
                      AppShimmer(
                        height: 6.h,
                        width: 100.w,
                        borderRadius: BorderRadius.circular(29.r),
                        isOnSurface: true,
                      ),
                    ],
                  ),
                )
              ],
            );
          },
          childCount: 6,
        ),
      ),
    );
  }

  Widget _buildSuccess(final List<CourseCategoryModel> categories) {
    return MultiSliver(
      children: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(
              top: 16.h,
              left: 16.w,
              right: 16.w,
            ),
            child: const AppTitleText(
              title: 'استكشف الأقسام الدراسية فى مراكز 6 أكتوبر',
              subtitle: 'رقم 1 فى التدريب المهنى',
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 16.h,
          ),
          sliver: CoursesGridView(
            categories: categories,
          ),
        ),
      ],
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
}
