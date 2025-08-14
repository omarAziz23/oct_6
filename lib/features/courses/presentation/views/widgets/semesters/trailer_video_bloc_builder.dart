import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/courses/presentation/manager/user_category/user_category_cubit.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/trailer_video_card.dart';

class TrailerVideoBlocBuilder extends StatelessWidget {
  const TrailerVideoBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCategoryCubit, UserCategoryState>(
      builder: (context, state) {
        switch (state) {
          case UserCategoryLoading():
            return AppShimmer(
              height: 58.h,
              borderRadius: BorderRadius.circular(16.r),
            );
          case UserCategorySuccess():
            return TrailerVideoCard(
              userCategory: state.userCategory,
            );
          case UserCategoryFailure():
            return const SizedBox.shrink();
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }
}
