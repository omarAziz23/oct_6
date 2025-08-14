import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/home/presentation/manager/categories/categories_cubit.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/home_categories/home_categories_list.dart';


class HomeCategoriesBlocBuilder extends StatelessWidget {
  const HomeCategoriesBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        return switch (state) {
          CategoriesLoading() => _buildLoading(),
          CategoriesSuccess() => _buildSuccess(state.categories),
          CategoriesFailure() => _buildFailure(state.errorMessage),
          _ => _buildPlaceHolder(),
        };
      },
    );
  }

  Widget _buildLoading() {
    return SizedBox(
      height: 304.h,
      child: ListView.separated(
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) => 16.horizontalSpace,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        itemBuilder: (context, index) {
          return Column(
            spacing: 8.h,
            children: [
              AppShimmer(
                height: 250.h,
                width: 165.w,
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
      ),
    );
  }

  Widget _buildSuccess(final List<CourseCategoryModel> categories) {
    return HomeCategoriesList(
      categories: categories,
    );
  }

  Widget _buildFailure(final String message) {
    return Text(message);
  }

  Widget _buildPlaceHolder() {
    return const Text('Unhandled state');
  }
}
