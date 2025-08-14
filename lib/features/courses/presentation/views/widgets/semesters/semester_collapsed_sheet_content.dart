import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/semesters_row_bloc_builder.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/trailer_video_bloc_builder.dart';
import 'package:october_6/features/courses/presentation/views/widgets/semesters/user_category_description_bloc_builder.dart';

class SemesterCollapsedSheetContent extends StatelessWidget {
  const SemesterCollapsedSheetContent({
    super.key,
    required this.categoryId,
  });

  final int categoryId;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8.h,
      children: [
        const UserCategoryDescriptionBlocBuilder(),
        SemestersRowBlocBuilder(
          categoryId: categoryId,
        ),
        const TrailerVideoBlocBuilder()
      ],
    );
  }
}
