import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';
import 'package:october_6/features/my_courses/presentation/manager/register_cubit/my_courses_cubit.dart';

class MyCoursesAddToFavorite extends StatelessWidget {
  const MyCoursesAddToFavorite({
    super.key,
    required this.course,
    required this.index,
  });

  final OnlineCourseModel course;
  final int index;

  @override
  Widget build(BuildContext context) {
    final MyCoursesCubit cubit = context.read<MyCoursesCubit>();
    return BlocListener<MyCoursesCubit, MyCoursesState>(
      listenWhen: (previous, current) => current is UpdateIsFavoriteSuccess && current.index == index || current is UpdateIsFavoriteFailure,
      listener: (context, state) {
        if (state is UpdateIsFavoriteSuccess) {
          if (state.successMessage == 'AddedToFavorites') {
            String message = 'تم إضافة الكورس إلى المفضلة';
            ToastHelper.showSuccessToast(message);
            return;
          } else if (state.successMessage == 'RemovedFromFavorites') {
            String message = 'تم إزالة الكورس من المفضلة';
            ToastHelper.showErrorToast(message);
            return;
          }
        } else if (state is UpdateIsFavoriteFailure) {
          ToastHelper.showErrorToast(state.errorMessage);
        }
      },
      child: GestureDetector(
        onTap: () => cubit.updateIsFavorite(courseId: course.courseId, index: index),
        child: Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: DynamicColors.backgroundCard(context),
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: 8.w,
            vertical: 8.h,
          ),
          child: BlocBuilder<MyCoursesCubit, MyCoursesState>(
            builder: (context, state) {
              final isLoading = state is UpdateIsFavoriteLoading && state.loadingIndex == index;
              if (isLoading) {
                return const CircularProgressIndicator(
                  color: AppColors.greenBrand,
                  strokeWidth: 2,
                );
              }
              return SvgPicture.asset(
                course.isFavorite == true ? AppSvgs.favoriteAdded : AppSvgs.favoriteAdd,
                colorFilter: ColorFilter.mode(
                  DynamicColors.icon(context),
                  BlendMode.srcIn,
                ),
                width: 24.w,
                height: 24.h,
              );
            },
          ),
        ),
      ),
    );
  }
}
