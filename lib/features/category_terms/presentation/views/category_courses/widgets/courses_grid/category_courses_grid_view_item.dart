import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_item_content.dart';

class CategoryCoursesGridViewItem extends StatelessWidget {
  const CategoryCoursesGridViewItem({
    super.key,
    required this.categoryCourse,
  });

  final CategoryCourse categoryCourse;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        children: [
          Expanded(
            child: AppCachedNetworkImage(
              imgUrl: categoryCourse.mainImagePathUrl,
              width: double.infinity,
              borderRadiusValue: 8.r,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 8.h,
                horizontal: 8.w,
              ),
              child: CoursesItemContent(
                itemSize: 12.w,
                title: categoryCourse.name,
                description: categoryCourse.shortDescription,
                rating: categoryCourse.review,
                studentCount: categoryCourse.traineeCount,
              ),
            ),
          )
        ],
      ),
    );
  }
}
