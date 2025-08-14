import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/add_new_payment_methods.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/payment_methods_bloc_builder.dart';

class PaymentMethods extends StatelessWidget {
  const PaymentMethods({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Column(
        spacing: 16.h,
        children: const [
          AddNewPaymentMethods(),
          PaymentMethodsBlocBuilder(),
        ],
      ),
    );
  }
}

