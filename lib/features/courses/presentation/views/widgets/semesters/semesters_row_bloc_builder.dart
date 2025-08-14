import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/category_courses_args.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/courses/data/models/semesters.dart';
import 'package:october_6/features/courses/presentation/manager/courses/courses_cubit.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/semester_container.dart';

class SemestersRowBlocBuilder extends StatelessWidget {
  const SemestersRowBlocBuilder({
    super.key, required this.categoryId,
  });
  final int categoryId;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        switch (state) {
          case SemestersLoading():
            return _buildLoading();
          case SemestersSuccess():
            return _buildSuccess(context, state.semesters);
          case SemestersFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildSuccess(BuildContext context, List<Semester> semesters) {
    final List<String> svgs = [
      AppSvgs.$1,
      AppSvgs.$2,
      AppSvgs.$3,
      AppSvgs.$4,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 8.w,
      children: List.generate(
        semesters.length,
        (index) => Expanded(
          child: SemesterContainer(
            svg: svgs[index % svgs.length],
            title: semesters[index].name,
            onTap: () {
              context.pushNamed(
                Routes.categoryTerms,
                arguments: CategoryCoursesArgs(
                  categoryId: categoryId,
                  semester: semesters[index],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      spacing: 8.w,
      children: List.generate(
        4,
        (index) => Expanded(
          child: AppShimmer(
            height: 100.h,
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      ),
    );
  }

  Widget _buildFailure(BuildContext context, String errorMessage) {
    return SizedBox(
      height: 100.h,
      child: Center(
        child: Text(
          errorMessage,
          style: TextStyles.styleH1Bold16(context),
        ),
      ),
    );
  }
}
