import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/request/data/models/request_category.dart';
import 'package:october_6/features/request/presentation/views/widgets/create_request/create_request_list.dart';

class RequestCategory extends StatelessWidget {
  const RequestCategory({
    super.key,
    required this.category,
    required this.categories,
  });

  final String category;
  final List<StudentRequestCategory> categories;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(right: 16.w, bottom: 8.h),
          child: Text(
            category,
            style: TextStyles.styleH1Bold16(context),
          ),
        ),
        CreateRequestList(
          categories: categories,
        ),
      ],
    );
  }
}
