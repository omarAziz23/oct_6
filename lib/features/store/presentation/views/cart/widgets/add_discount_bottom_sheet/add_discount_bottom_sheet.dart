import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/add_discount_bottom_sheet/add_discount_header.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_text_field.dart';

class AddDiscountBottomSheet extends StatelessWidget {
  const AddDiscountBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final CartCubit cubit = context.read<CartCubit>();
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BottomSheetHandle(margin: EdgeInsets.zero),
            8.verticalSpace,
            const AddDiscountHeader(),
            16.verticalSpace,
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'ادخل كود الخصم',
                style: TextStyles.styleSubtitleMedium14(context),
              ),
            ),
            6.verticalSpace,
            const CartTextField(
              hint: 'ادخل كود الخصم',
            ),
            16.verticalSpace,
            AppButton(
              onTap: () {
                cubit.addDiscountCode();
                context.pop();
              },
              title: 'تفعيل الكود',
              borderRadius: BorderRadius.circular(12.r),
            ),
          ],
        ),
      ),
    );
  }
}
