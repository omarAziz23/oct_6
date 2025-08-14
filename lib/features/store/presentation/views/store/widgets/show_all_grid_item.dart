import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/font_weight_helper.dart';
import 'package:october_6/core/models/arguments_models/store_product_details_args.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/core/widgets/star_rating.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/repo/store_hive.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class ShowAllGridItem extends StatelessWidget {
  const ShowAllGridItem({super.key, required this.product});

  final ProductItemModel product;

  @override
  Widget build(BuildContext context) {
    final CartCubit cartCubit = context.read<CartCubit>();
    bool hasDiscount = product.discount != null && product.discount! > 0;
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Column(
        children: [
          Stack(
            children: [
              AppCachedNetworkImage(
                imgUrl: product.mainImagePathUrl ?? '',
                width: double.infinity,
                height: 150.h,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: DynamicColors.backgroundCard(context),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: SvgPicture.asset(
                        AppSvgs.favoriteAdded,
                        width: 24.w,
                        height: 24.h,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(8.r),
                      decoration: BoxDecoration(
                        color: DynamicColors.backgroundCard(context),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: AppGradientText(
                        text: product.categoryName,
                        style: TextStyles.styleH1Bold12(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Column(
              spacing: 10.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        product.courseName,
                        style: TextStyles.styleH1Bold16(context),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (hasDiscount)
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: AppGradientText(
                          text: '${product.discount?.toInt()}% Off',
                          style: TextStyles.styleH1Bold14(context),
                        ),
                      )
                  ],
                ),
                Row(
                  children: [
                    StarRating(rating: product.review),
                    4.horizontalSpace,
                    Text(
                      product.review.toStringAsFixed(1),
                      style: TextStyles.styleH1Bold14(context),
                    ),
                    const Spacer(),
                    if (hasDiscount && product.price != null)
                      Text(
                        '${product.price?.toInt()} ج.م',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: DynamicColors.borderDarkGrey(context),
                          fontWeight: FontWeightHelper.bold,
                          decoration: TextDecoration.lineThrough,
                          decorationColor: DynamicColors.borderDarkGrey(context),
                          decorationThickness: 40.h,
                        ),
                      ),
                    4.horizontalSpace,
                    AppGradientText(
                      text: getPrice(),
                      style: TextStyles.styleH1Bold14(context),
                    ),
                  ],
                ),
                IntrinsicHeight(
                  child: Row(
                    spacing: 8.w,
                    children: [
                      Expanded(
                        child: BlocBuilder<CartCubit, CartState>(
                          builder: (context, state) {
                            if (StoreHive.isCourseInHive(product.courseId)) {
                              return AppButton(
                                onTap: () {
                                  context.pushNamed(Routes.cart, arguments: cartCubit);
                                },
                                isFilled: false,
                                borderRadius: BorderRadius.circular(10.r),
                                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                                titleWidget: Row(
                                  spacing: 8.w,
                                  children: [
                                    SvgPicture.asset(
                                      AppSvgs.shoppingCart,
                                      width: 24.w,
                                      height: 24.h,
                                    ),
                                    Text(
                                      'عرض السلة',
                                      style: TextStyles.styleH1Bold16(context),
                                    ),
                                  ],
                                ),
                              );
                            } else {
                              return AppButton(
                                onTap: () async {
                                  await cartCubit.addToCart(product);
                                },
                                isFilled: false,
                                borderRadius: BorderRadius.circular(10.r),
                                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                                titleWidget: Row(
                                  spacing: 8.w,
                                  children: [
                                    SvgPicture.asset(
                                      AppSvgs.shoppingCart,
                                      width: 24.w,
                                      height: 24.h,
                                    ),
                                    Text(
                                      'اضف الى السلة',
                                      style: TextStyles.styleH1Bold16(context),
                                    ),
                                  ],
                                ),
                              );
                            }
                          },
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          context.pushNamed(
                            Routes.storeProductDetails,
                            arguments: StoreProductDetailsArgs(product: product, cartCubit: cartCubit),
                          );
                        },
                        child: Container(
                          width: 60.w,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.mintGreen,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          padding: EdgeInsets.all(8.r),
                          child: Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 12.w,
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  String getPrice() {
    if (product.discount != null) {
      return '${product.priceAfterDiscount?.toInt()} ج.م';
    } else {
      return '${product.price?.toInt()} ج.م';
    }
  }
}
