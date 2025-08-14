import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class StoreProductDetailsArgs {
  final ProductItemModel product;
  final CartCubit cartCubit;

  StoreProductDetailsArgs({required this.product, required this.cartCubit});
}