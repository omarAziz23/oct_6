import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/filters/filter_course_model.dart';
import 'package:october_6/features/store/presentation/manager/filter_result_cubit/filter_result_cubit.dart';
import 'package:october_6/features/store/presentation/views/filter_results/widgets/filter_results_list.dart';

class FilteredCoursesBlocBuilder extends StatelessWidget {
  const FilteredCoursesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterResultCubit, FilterResultState>(
      builder: (context, state) {
        switch (state) {
          case FilterCoursesLoading():
            return buildLoading(context);
          case FilterCoursesSuccess():
            return buildSuccess(context);
          case FilterCoursesPaginationLoading():
            return buildSuccess(context);
          case FilterCoursesFailure():
            return buildFailure(context, state.message);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget buildSuccess(BuildContext context) {
    final List<FilterCourseModel> filteredCourses = context.read<FilterResultCubit>().filteredCourses;
    return filteredCourses.isNotEmpty
        ? FilterResultsList(
            filteredCourses: filteredCourses,
          )
        : buildFailure(context, 'لا يوجد نتائج');
  }

  Widget buildLoading(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greenBrand,
      ),
    );
  }

  Widget buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }
}
