import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/lectures/lectures_main_list_item.dart';

class LecturesMainList extends StatelessWidget {
  const LecturesMainList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: 2,
      itemBuilder: (context, index) {
        return const LectureMainListItem();
      },
      separatorBuilder: (_, __) => 16.verticalSpace,
    );
  }
}
