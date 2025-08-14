import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/category_terms/presentation/manager/category_term_cubit/category_term_cubit.dart';

class AddToFavoriteButton extends StatelessWidget {
  const AddToFavoriteButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CategoryTermCubit cubit = context.read<CategoryTermCubit>();
    return BlocListener<CategoryTermCubit, CategoryTermState>(
      listener: (context, state) {
        if (state is UpdateIsFavoriteLoading) {
          showLoadingDialog(context);
        } else if (state is UpdateIsFavoriteSuccess) {
          context.pop();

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
          context.pop();
          ToastHelper.showErrorToast(state.errorMessage);
        }
      },
      child: GestureDetector(
        onTap: () => cubit.updateIsFavorite(courseId: cubit.course?.id ?? 0),
        child: Container(
          decoration: BoxDecoration(
            color: DynamicColors.backgroundCard(context),
            borderRadius: BorderRadius.circular(8.r),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: 12.w,
            vertical: 12.h,
          ),
          child: SvgPicture.asset(
            AppSvgs.favoriteAdd,
            colorFilter: ColorFilter.mode(
              DynamicColors.icon(context),
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
