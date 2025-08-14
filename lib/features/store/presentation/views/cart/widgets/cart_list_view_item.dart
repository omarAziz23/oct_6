import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class CartListViewItem extends StatelessWidget {
  const CartListViewItem({
    super.key,
    required this.order,
  });

  final ProductItemModel order;

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    log(order.price.toString());
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              order.courseName,
              style: TextStyles.styleH1Bold16(context),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                AppGradientText(
                  text: order.discount != null && order.discount! > 0 ? '${order.priceAfterDiscount} ج.م' : '${order.price} ج.م',
                  style: TextStyles.styleH1Bold16(context),
                ),
                8.horizontalSpace,
                GestureDetector(
                  onTap: () => cubit.removeFromCart(order),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppSvgs.bagCross,
                        height: 24.h,
                        width: 24.w,
                      ),
                      4.horizontalSpace,
                      Text(
                        'حذف',
                        style: TextStyles.styleSubtitleMedium14(
                          context,
                          color: AppColors.textError,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
