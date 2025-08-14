import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_bottom_sheet/courses_bottom_sheet_bloc_builder.dart';
import 'package:october_6/features/courses/presentation/views/widgets/courses_bottom_sheet/courses_bottom_sheet_header.dart';

class CoursesBottomSheetContent extends StatelessWidget {
  const CoursesBottomSheetContent({super.key, required this.category});

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CoursesBottomSheetHeader(category: category,),
        16.verticalSpace,
        const CoursesBottomSheetBlocBuilder()
      ],
    );
  }
}

