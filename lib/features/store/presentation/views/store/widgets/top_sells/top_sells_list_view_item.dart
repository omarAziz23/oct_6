import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/arguments_models/filter_args.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class TopSellsListViewItem extends StatelessWidget {
  const TopSellsListViewItem({
    super.key,
    required this.category,
  });

  final StoreCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(
          Routes.filter,
          arguments: FilterArgs(
            cartCubit: context.read<CartCubit>(),
            selectedCategory: category,
          ),
        );
      },
      child: Container(
        width: 237.w,
        decoration: BoxDecoration(
          color: DynamicColors.backgroundCard(context),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  AppCachedNetworkImage(
                    imgUrl: category.mainImagePathUrl ?? '',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    borderRadiusValue: 16.r,
                  ),
                  // Positioned(
                  //   top: 16.h,
                  //   left: 16.w,
                  //   child: Container(
                  //     padding: EdgeInsets.all(4.r),
                  //     decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(4.r),
                  //       color: DynamicColors.backgroundCard(context),
                  //     ),
                  //     child: Row(
                  //       spacing: 4.w,
                  //       mainAxisSize: MainAxisSize.min,
                  //       mainAxisAlignment: MainAxisAlignment.center,
                  //       children: [
                  //         SvgPicture.asset(
                  //           AppSvgs.statUp,
                  //           width: 16.w,
                  //           height: 16.h,
                  //         ),
                  //         Text(
                  //           '250 شراء',
                  //           style: TextStyles.styleSubtitleMedium14(context),
                  //         )
                  //       ],
                  //     ),
                  //   ),
                  // )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: AppGradientText(
                text: category.name,
                style: TextStyles.styleH1Bold16(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
