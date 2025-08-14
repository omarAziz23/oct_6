import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/guest_collapsed_sheet_content.dart';

class CollapsedSheet extends StatelessWidget {
  const CollapsedSheet({
    super.key,
    required this.category,
  });

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Column(
            children: [
              const BottomSheetHandle(),
              GuestCollapsedSheetContent(category: category),
              16.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }
}
