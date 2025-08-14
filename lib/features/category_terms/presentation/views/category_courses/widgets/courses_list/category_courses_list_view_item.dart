import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_item_content.dart';

class CoursesListViewItem extends StatelessWidget {
  const CoursesListViewItem({
    super.key,
    required this.categoryCourse,
  });

  final CategoryCourse categoryCourse;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110.h,
      decoration: BoxDecoration(
        color: DynamicColors.backgroundCard(context),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: AppCachedNetworkImage(
              imgUrl: categoryCourse.mainImagePathUrl,
              width: double.infinity,
              height: double.infinity,
              borderRadiusValue: 8.r,
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: 8.h,
                horizontal: 8.w,
              ),
              child: CoursesItemContent(
                itemSize: 14.w,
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
