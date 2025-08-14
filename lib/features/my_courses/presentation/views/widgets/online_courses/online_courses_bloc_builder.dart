import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/no_result.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';
import 'package:october_6/features/my_courses/presentation/views/widgets/online_courses/online_courses_body.dart';

class OnlineCoursesBlocBuilder extends StatelessWidget {
  const OnlineCoursesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyCoursesCubit, MyCoursesState>(
      buildWhen: (previous, current) => current is OnlineCoursesLoading || current is OnlineCoursesPaginationLoading || current is OnlineCoursesSuccess,
      builder: (context, state) {
        switch (state) {
          case OnlineCoursesLoading():
            return _buildLoading();
          case OnlineCoursesPaginationLoading():
            return _buildSuccess(context);
          case OnlineCoursesSuccess():
            return _buildSuccess(context);
          case OnlineCoursesFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greenBrand,
      ),
    );
  }

  Widget _buildSuccess(BuildContext context) {
    final List<OnlineCourseModel> courses = context.read<MyCoursesCubit>().onlineCoursesList;
    if (courses.isNotEmpty) {
      return OnlineCoursesBody(
        courses: courses,
      );
    }
    return const Center(
      child: NoResult(title: 'لا يوجد كورسات اونلاين'),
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
