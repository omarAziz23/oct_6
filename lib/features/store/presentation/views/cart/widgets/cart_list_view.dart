import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/repo/store_hive.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';
import 'package:october_6/features/store/presentation/views/cart/widgets/cart_list_view_item.dart';

class CartListView extends StatelessWidget {
  const CartListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      buildWhen: (previous, current) => current is CartUpdated,
      builder: (context, state) {
        final List<ProductItemModel> orders = StoreHive.loadOrders();
        return ListView.separated(
          itemBuilder: (context, index) {
            return CartListViewItem(
              order: orders[index],
            );
          },
          separatorBuilder: (_, __) => 2.verticalSpace,
          itemCount: orders.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
        );
      },
    );
  }
}
