import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:october_6/core/resources/assets.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/add_discount_bottom_sheet/add_discount_header.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_bottom_sheet/payment_code.dart';

class PaymentBottomSheet extends StatelessWidget {
  const PaymentBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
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
            Lottie.asset(
              AppLotties.success,
              repeat: false,
              width: 293.w,
              height: 293.h,
            ),
            16.verticalSpace,
            Text(
              'يرجى نسخ كود الدفع لاتمام الشراء فى فرع مصر الجديدة',
              style: TextStyles.styleH1Bold16(context, color: AppColors.disabled),
              textAlign: TextAlign.center,
            ),
            16.verticalSpace,
            const PaymentCode(),
          ],
        ),
      ),
    );
  }
}

