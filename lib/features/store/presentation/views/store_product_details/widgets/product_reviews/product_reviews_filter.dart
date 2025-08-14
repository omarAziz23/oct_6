import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/filter_button.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';

class ProductReviewsFilter extends StatelessWidget {
  const ProductReviewsFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> tabs = ['الكل', '5', '4', '3', '2', '1'];

    return BlocBuilder<StoreProductCubit, StoreProductState>(
      builder: (context, state) {
        final int filterIndex = context.read<StoreProductCubit>().filterIndex;
        final StoreProductCubit cubit = context.read<StoreProductCubit>();
        return SizedBox(
          height: 40.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              tabs.length,
              (index) {
                final isSelected = index == filterIndex;
                return FilterButton(
                  title: tabs[index],
                  isSelected: isSelected,
                  onTap: () {
                    cubit.updateFilterIndex(index);
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
