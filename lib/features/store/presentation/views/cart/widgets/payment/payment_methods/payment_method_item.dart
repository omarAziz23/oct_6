import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/selectable_circle.dart';

class PaymentMethodItem extends StatelessWidget {
  const PaymentMethodItem({
    super.key,
    required this.isSelected,
    this.svg,
    this.title,
    this.value,
    this.trailing,
    required this.payMethod,
  });

  final bool isSelected;
  final PayMethod payMethod;
  final String? svg;
  final String? title;
  final String? value;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    return GestureDetector(
      onTap: () {
        cubit.selectPayMethod(payMethod: payMethod);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: DynamicColors.background(context),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          spacing: 10.w,
          children: [
            SelectableCircle(
              isSelected: isSelected,
            ),
            if (svg != null)
              SvgPicture.asset(
                svg!,
                width: 16.w,
                height: 16.h,
              ),
            Expanded(
              child: Text(
                title ?? payMethod.name,
                style: TextStyles.styleH1Bold14(
                  context,
                  color: DynamicColors.textParagraph(context),
                ),
              ),
            ),
            trailing ??
                Text(
                  value ?? '',
                  style: TextStyles.styleParagraphRegular14(
                    context,
                    color: AppColors.disabled,
                  ),
                  textDirection: TextDirection.ltr,
                ),
          ],
        ),
      ),
    );
  }
}
