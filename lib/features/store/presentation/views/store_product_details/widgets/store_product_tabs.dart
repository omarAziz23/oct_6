import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/custom_tab_bar.dart';
import 'package:october_6/features/store/presentation/manager/store_product_cubit/store_product_cubit.dart';

class StoreProductTabs extends StatelessWidget {
  const StoreProductTabs({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> tabTitles = [
      'الادوات',
      'الخصائص',
      'المحاضرات',
      'اراء الطلاب',
    ];
    final StoreProductCubit cubit = context.read<StoreProductCubit>();
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: BlocBuilder<StoreProductCubit, StoreProductState>(
            buildWhen: (previous, current) => current is StoreProductTabChanged,
            builder: (context, state) {
              return CustomTabBar(
                tabTitles: tabTitles,
                selectedIndex: cubit.productDetailsTabIndex,
                onTabChanged: (index) => cubit.changeProductDetailsTab(index),
              );
            },
          ),
        ),
      ],
    );
  }
}
