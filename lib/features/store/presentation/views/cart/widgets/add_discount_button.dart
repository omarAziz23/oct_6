import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/add_discount_bottom_sheet/add_discount_bottom_sheet.dart';

class AddDiscountButton extends StatelessWidget {
  const AddDiscountButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              'كوبون خصم',
              style: TextStyles.styleH1Bold16(context),
            ),
          ),
          BlocBuilder<CartCubit, CartState>(
            buildWhen: (previous, current) => current is AddDiscount,
            builder: (context, state) {
              if (cubit.discountCode == null) {
                return GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      useSafeArea: true,
                      isScrollControlled: true,
                      elevation: 0,
                      backgroundColor: DynamicColors.backgroundCard(context),
                      builder: (_) {
                        return BlocProvider.value(
                          value: cubit,
                          child: const AddDiscountBottomSheet(),
                        );
                      },
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      gradient: AppColors.appGradient,
                    ),
                    child: Row(
                      spacing: 8.w,
                      children: [
                        Text(
                          'اضافة كود خصم',
                          style: TextStyles.styleH1Bold14(context, color: AppColors.textDark),
                        ),
                        Icon(
                          Icons.add_rounded,
                          size: 24.w,
                          color: AppColors.textDark,
                        )
                      ],
                    ),
                  ),
                );
              } else {
                return Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppGradientText(
                        text: '-50 ج.م',
                        style: TextStyles.styleH1Bold16(context),
                      ),
                      GestureDetector(
                        onTap: () {
                          cubit.removeDiscountCode();
                        },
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
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
