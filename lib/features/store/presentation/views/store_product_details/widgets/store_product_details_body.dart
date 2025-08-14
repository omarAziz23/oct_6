import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/store_product_details_header.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/store_product_tab_view.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/store_product_tabs.dart';

class StoreProductDetailsBody extends StatelessWidget {
  const StoreProductDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: StoreProductDetailsHeader(),
        ),
        SliverToBoxAdapter(
          child: Container(
            color: DynamicColors.backgroundCard(context),
            child: const StoreProductTabs(),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          sliver: const StoreProductTabView(),
        ),
      ],
    );
  }
}
