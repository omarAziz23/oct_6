import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_shimmer.dart';
import 'package:october_6/features/courses/data/models/user_category_model.dart';
import 'package:october_6/features/courses/presentation/manager/user_category/user_category_cubit.dart';

class UserCategoryDescriptionBlocBuilder extends StatelessWidget {
  const UserCategoryDescriptionBlocBuilder({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCategoryCubit, UserCategoryState>(
      builder: (context, state) {
        switch (state) {
          case UserCategoryLoading():
            return _buildLoading(context);
          case UserCategorySuccess():
            return _buildSuccess(context, state.userCategory);
          case UserCategoryFailure():
            return _buildFailure(context, state.errorMessage);
          default:
            return const SizedBox.shrink();
        }
      },
    );
  }

  Widget _buildLoading(BuildContext context) {
    return Column(
      children: [
        AppShimmer(
          height: 6.h,
          width: 100.w,
          borderRadius: BorderRadius.circular(12.r),
        ),
        16.verticalSpace,
        AppShimmer(
          height: 6.h,
          borderRadius: BorderRadius.circular(12.r),
        ),
        8.verticalSpace,
        AppShimmer(
          height: 6.h,
          borderRadius: BorderRadius.circular(12.r),
        ),
        8.verticalSpace,
        AppShimmer(
          height: 6.h,
          width: 200.w,
          borderRadius: BorderRadius.circular(12.r),
        ),
        8.verticalSpace,
      ],
    );
  }

  Widget _buildSuccess(BuildContext context,UserCategoryModel userCategory) {
    return Column(
      spacing: 8.h,
      children: [
        Text(
          'الوصف',
          style: TextStyles.styleH1Bold16(context),
        ),
        Text(
          userCategory.localDescription,
          style: TextStyles.styleH1Bold12(
            context,
            color: DynamicColors.textParagraph(context),
          ),
          textAlign: TextAlign.center,
        ),
      ],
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
