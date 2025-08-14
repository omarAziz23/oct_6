import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class FilterArgs {
  final StoreCategoryModel? selectedCategory;
  final CartCubit cartCubit;

  FilterArgs({this.selectedCategory, required this.cartCubit});
}
