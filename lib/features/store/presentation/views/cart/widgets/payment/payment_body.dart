import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/add_discount_button.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_header.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_list_view.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/add_basic_info/add_basic_info.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/confirm_payment_button.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/payment/payment_methods/payment_methods.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/total_price.dart';

class PaymentBody extends StatelessWidget {
  const PaymentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          2.verticalSpace,
          const CartHeader(),
          2.verticalSpace,
          const CartListView(),
          2.verticalSpace,
          const AddDiscountButton(),
          2.verticalSpace,
          const TotalPrice(),
          8.verticalSpace,
          const PaymentMethods(),
          8.verticalSpace,
          if (!isUser) const AddBasicInfo(),
          8.verticalSpace,
          const ConfirmPaymentButton(),
        ],
      ),
    );
  }
}
