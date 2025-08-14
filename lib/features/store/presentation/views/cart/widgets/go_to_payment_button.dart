import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/core/widgets/app_button.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/repo/store_hive.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class GoToPaymentButton extends StatelessWidget {
  const GoToPaymentButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final CartCubit cartCubit = context.read<CartCubit>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: AppButton(
        onTap: () {
          final List<ProductItemModel> orders = StoreHive.loadOrders();
          if (orders.isEmpty) {
            ToastHelper.showErrorToast('السلة فارغه الرجاء اضافة منتجات');
          } else {
            context.pushReplacementNamed(
              Routes.payment,
              arguments: cartCubit.isInSetting ? null : cartCubit,
            );
          }
        },
        title: 'الانتقال الى عملية الدفع',
      ),
    );
  }
}
