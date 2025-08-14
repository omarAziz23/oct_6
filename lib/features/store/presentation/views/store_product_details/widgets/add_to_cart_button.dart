import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/store/data/repo/store_hive.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';

class AddToCartButton extends StatelessWidget {
  const AddToCartButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CartCubit cartCubit = context.read<CartCubit>();
    final StoreProductCubit storeProductCubit = context.read<StoreProductCubit>();

    return BlocBuilder<StoreProductCubit, StoreProductState>(
      buildWhen: (previous, current) => current is CourseDetailsLoading || current is CourseDetailsSuccess || current is CourseDetailsFailure,
      builder: (context, state) {
        if (state is CourseDetailsSuccess) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            color: DynamicColors.backgroundCard(context),
            child: IntrinsicHeight(
              child: BlocBuilder<CartCubit, CartState>(
                buildWhen: (previous, current) => current is CartUpdated,
                builder: (context, state) {
                  if (StoreHive.isCourseInHive(storeProductCubit.product.courseId)) {
                    return AppButton(
                      onTap: () {
                        context.pushNamed(Routes.cart, arguments: cartCubit);
                      },
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      borderRadius: BorderRadius.circular(10.r),
                      titleWidget: Row(
                        spacing: 8.w,
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppSvgs.shoppingCart,
                            width: 24.w,
                            height: 24.h,
                            colorFilter: const ColorFilter.mode(
                              AppColors.textDark,
                              BlendMode.srcIn,
                            ),
                          ),
                          Text(
                            'عرض السلة',
                            style: TextStyles.styleH1Bold16(
                              context,
                              color: AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return AppButton(
                      onTap: () {
                        cartCubit.addToCart(storeProductCubit.product);
                      },
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      borderRadius: BorderRadius.circular(10.r),
                      titleWidget: Row(
                        spacing: 8.w,
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            AppSvgs.shoppingCart,
                            width: 24.w,
                            height: 24.h,
                            colorFilter: const ColorFilter.mode(
                              AppColors.textDark,
                              BlendMode.srcIn,
                            ),
                          ),
                          Text(
                            'اضف الى السلة',
                            style: TextStyles.styleH1Bold16(
                              context,
                              color: AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }
}
