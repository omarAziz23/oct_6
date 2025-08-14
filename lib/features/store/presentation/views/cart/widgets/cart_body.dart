import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/add_discount_button.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_header.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_list_view.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/go_to_payment_button.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/total_price.dart';

class CartBody extends StatelessWidget {
  const CartBody({super.key});


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        2.verticalSpace,
        const CartHeader(),
        2.verticalSpace,
        const CartListView(),
        2.verticalSpace,
        const AddDiscountButton(),
        2.verticalSpace,
        const TotalPrice(),
        const Spacer(),
        const GoToPaymentButton(),
      ],
    );
  }
}
