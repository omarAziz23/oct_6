import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/count_statistics/count_statistics_bloc_builder.dart';

class CountStatisticsGrid extends StatelessWidget {
  const CountStatisticsGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.h),
      child: GridView.builder(
        itemCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16.h,
          crossAxisSpacing: 16.w,
          childAspectRatio: 172.5.w / 106.h,
        ),
        itemBuilder: (context, index) {
          return CountStatisticsBlocBuilder(
            index: index,
          );
        },
      ),
    );
  }
}
