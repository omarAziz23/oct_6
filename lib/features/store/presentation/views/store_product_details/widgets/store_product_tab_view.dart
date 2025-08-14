import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/lectures/product_lectures.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/product_reviews/product_reviews.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/properties/product_properties.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/tools/store_product_tools.dart';

class StoreProductTabView extends StatelessWidget {
  const StoreProductTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StoreProductCubit, StoreProductState>(
      buildWhen: (previous, current) => current is StoreProductTabChanged,
      builder: (context, state) {
        return switch (context.read<StoreProductCubit>().productDetailsTabIndex) {
          0 => const SliverToBoxAdapter(child: StoreProductTools()),
          1 => const SliverToBoxAdapter(child: ProductProperties()),
          2 => const ProductLectures(),
          3 => const ProductReviews(),
          _ => const SliverToBoxAdapter(child: SizedBox.shrink()),
        };
      },
    );
  }
}
