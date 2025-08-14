import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/store/presentation/views/store_product_details/widgets/lectures/lecture_sub_list_item.dart';

class LecturesSubList extends StatelessWidget {
  const LecturesSubList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return const LecturesSubListItem();
      },
      separatorBuilder: (_, __) => 8.verticalSpace,
      itemCount: 3,
    );
  }
}
