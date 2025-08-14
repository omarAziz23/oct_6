import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/semester_collapsed_sheet.dart';

class SemestersBottomSheet extends StatelessWidget {
  const SemestersBottomSheet({super.key, required this.category});

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16.r),
        ),
      ),
      child: SemesterCollapsedSheet(
        category: category,
      ),
    );
  }
}
