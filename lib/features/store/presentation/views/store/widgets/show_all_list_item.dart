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
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class ShowAllListItem extends StatelessWidget {
  const ShowAllListItem({super.key, required this.product});

  final ProductItemModel product;

  @override
  Widget build(BuildContext context) {
    bool hasDiscount = product.discount != null && product.discount! > 0;
    final CartCubit cartCubit = context.read<CartCubit>();

    return GestureDetector(
      onTap: () => context.pushNamed(
        Routes.storeProductDetails,
        arguments: StoreProductDetailsArgs(product: product, cartCubit: cartCubit),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: DynamicColors.backgroundCard(context),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                AppCachedNetworkImage(
                  imgUrl: product.mainImagePathUrl ?? '',
                  width: 150.h,
                  height: 114.h,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: 140.w,
                    ),
                    child: Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: BoxDecoration(
                        color: DynamicColors.backgroundCard(context),
                        borderRadius: BorderRadius.circular(4.r),
                      ),
                      child: AppGradientText(
                        text: product.categoryName,
                        style: TextStyles.styleH1Bold12(context),
                      ),
                    ),
                  ),
                )
              ],
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.courseName,
                          style: TextStyles.styleH1Bold16(context),
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (hasDiscount)
                          Directionality(
                            textDirection: TextDirection.ltr,
                            child: AppGradientText(
                              text: '${product.discount?.toInt()}% Off',
                              style: TextStyles.styleH1Bold14(context),
                            ),
                          ),
                      ],
                    ),
                    8.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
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
                                AppGradientText(
                                  text: getPrice(),
                                  style: TextStyles.styleH1Bold14(context),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  color: AppColors.star,
                                  size: 20.w,
                                ),
                                Text(
                                  product.review.toStringAsFixed(1),
                                  style: TextStyles.styleH1Bold14(context),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SvgPicture.asset(
                          AppSvgs.favoriteAdded,
                          width: 24.w,
                          height: 24.h,
                          colorFilter: ColorFilter.mode(
                            DynamicColors.icon(context),
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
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
