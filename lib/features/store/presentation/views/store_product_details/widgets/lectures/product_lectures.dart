import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/lectures/lectures_main_list.dart';
import 'package:sliver_tools/sliver_tools.dart';

class ProductLectures extends StatelessWidget {
  const ProductLectures({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiSliver(
      children: [
        Text(
          '120 محاضرة',
          style: TextStyles.styleH1Bold16(context),
        ),
        16.verticalSpace,
        const LecturesMainList(),
      ],
    );
  }
}


