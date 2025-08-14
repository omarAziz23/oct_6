import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/tools/product_tools_item.dart';

class StoreProductTools extends StatelessWidget {
  const StoreProductTools({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8.h,
      children: const [
        ProductToolsItem(),
        ProductToolsItem(),
        ProductToolsItem(),
      ],
    );
  }
}
