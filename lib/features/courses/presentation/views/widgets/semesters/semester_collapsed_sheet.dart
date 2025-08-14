import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/widgets/bottom_sheet_handle.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/semester_collapsed_sheet_content.dart';

class SemesterCollapsedSheet extends StatelessWidget {
  const SemesterCollapsedSheet({super.key, required this.category});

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
              SemesterCollapsedSheetContent(
                categoryId: category.id,
              ),
              16.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }
}
