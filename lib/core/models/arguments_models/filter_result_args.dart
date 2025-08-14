import 'package:october_6/features/store/data/models/filters/filter_options.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

class FilterResultArgs {
  final FilterOptions filterOptions;
  final CartCubit cartCubit;

  FilterResultArgs({required this.filterOptions, required this.cartCubit});
}
