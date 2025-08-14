import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/profile/data/models/favorite_course_model.dart';
import 'package:october_6/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:october_6/features/profile/presentation/views/favorite/widgets/favorite_grid_view.dart';

class FavoriteCoursesBlocBuilder extends StatelessWidget {
  const FavoriteCoursesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        switch (state) {
          case FavoriteCoursesLoading():
            return _buildLoading();
          case FavoriteCoursesSuccess():
            return _buildSuccess(context, state.favoriteCourses);
          case FavoriteCoursesFailure():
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

  Widget _buildSuccess(BuildContext context, final List<FavoriteCourseModel> favoriteCourses) {
    if (favoriteCourses.isNotEmpty) {
      return FavoriteGridView(
        favoriteCourses: favoriteCourses,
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
