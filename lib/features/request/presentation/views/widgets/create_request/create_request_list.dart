import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/request/data/models/request_category.dart';
import 'package:october_6/features/request/presentation/views/widgets/create_request/create_request_list_item.dart';

class CreateRequestList extends StatelessWidget {
  const CreateRequestList({
    super.key,
    required this.categories,
  });

  final List<StudentRequestCategory> categories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        itemBuilder: (context, index) {
          return CreateRequestListItem(
            category: categories[index],
          );
        },
        separatorBuilder: (_, __) => 8.horizontalSpace,
        itemCount: categories.length,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
