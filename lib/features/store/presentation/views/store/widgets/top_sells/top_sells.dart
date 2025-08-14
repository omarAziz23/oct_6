import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/store/presentation/views/store/widgets/top_sells/top_sells_bloc_builder.dart';

class TopSells extends StatelessWidget {
  const TopSells({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16.h,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Text(
            'اقسام الدورات الأكثر مبيعًا',
            style: TextStyles.styleH1Bold16(context),
          ),
        ),
        const TopSellsBlocBuilder(),
      ],
    );
  }
// const ShowMore(
// title: 'اقسام الدورات الأكثر مبيعًا',
// showMoreText: '',
// ),
}
