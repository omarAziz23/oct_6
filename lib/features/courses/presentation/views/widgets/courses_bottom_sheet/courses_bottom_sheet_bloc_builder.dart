import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/widgets/guest_category_details/guest_category_bottom_sheet_details_content.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/features/courses/presentation/manager/courses/courses_cubit.dart';
import 'package:october_6/core/widgets/guest_category_details/guest_category_loading.dart';

class CoursesBottomSheetBlocBuilder extends StatelessWidget {
  const CoursesBottomSheetBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoursesCubit, CoursesState>(
      builder: (context, state) {
        return switch (state) {
          GuestCategoryLoading() => _buildLoading(),
          GuestCategorySuccess() => _buildSuccess(state.category),
          GuestCategoryFailure() => _buildFailure(state.errorMessage),
          _ => _buildPlaceHolder(),
        };
      },
    );
  }

  Widget _buildLoading() {
    return const CategoryGuestLoading();
  }

  Widget _buildSuccess(final GuestCategory category) {
    return GuestCategoryBottomSheetDetailsContent(
      category: category,
    );
  }

  Widget _buildFailure(final String message) {
    return Text(message);
  }

  Widget _buildPlaceHolder() {
    return const Text('Unhandled state');
  }
}
