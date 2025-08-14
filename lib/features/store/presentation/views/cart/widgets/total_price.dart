import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/core/widgets/app_gradient_text.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/repo/store_hive.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class TotalPrice extends StatelessWidget {
  const TotalPrice({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              'الاجمالى',
              style: TextStyles.styleH1Bold16(context),
            ),
          ),
          Expanded(
            child: BlocBuilder<CartCubit, CartState>(
              buildWhen: (previous, current) => current is CartUpdated,
              builder: (context, state) {
                final List<ProductItemModel> orders = StoreHive.loadOrders();
                final int totalPrice = orders.fold(0, (sum, item) => sum + (item.priceAfterDiscount ?? item.price ?? 0));

                return AppGradientText(
                  text: '$totalPrice ج.م',
                  style: TextStyles.styleH1Bold16(context),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
