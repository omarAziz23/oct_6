import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';
import 'package:october_6/features/category_terms/presentation/manager/check_enrollment_cubit/check_enrollment_cubit.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_details_body.dart';

class CategoryTermBlocBuilder extends StatelessWidget {
  const CategoryTermBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final CheckEnrollmentCubit cubit = context.read<CheckEnrollmentCubit>();
    return BlocConsumer<CategoryTermCubit, CategoryTermState>(
      listenWhen: (previous, current) => current is CategoryCourseSuccess,
      listener: (context, state) {
        if (state is CategoryCourseSuccess) {
          cubit.checkCourseEnroll(
            courseId: state.course.id.toString(),
          );
        }
      },
      buildWhen: (previous, current) => current is CategoryCourseSuccess || current is CategoryCourseFailure || current is CategoryCourseLoading,
      builder: (context, state) {
        return switch (state) {
          CategoryCourseLoading() => _buildLoading(),
          CategoryCourseSuccess() => _buildSuccess(state.course),
          CategoryCourseFailure() => _buildFailure(context, state.errorMessage),
          _ => _buildPlaceHolder(),
        };
      },
    );
  }

  _buildLoading() {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.greenBrand,
      ),
    );
  }

  _buildSuccess(categoryCourses) {
    return const CategoryTermDetailsBody();
  }

  _buildFailure(BuildContext context, String errorMessage) {
    return Center(
      child: Text(
        errorMessage,
        style: TextStyles.styleH1Bold16(context),
        textAlign: TextAlign.center,
      ),
    );
  }

  _buildPlaceHolder() {
    return const SizedBox.shrink();
  }
}
