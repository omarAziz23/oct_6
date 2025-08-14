import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/resources/colors.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_item_content.dart';
import 'package:october_6/features/my_courses/data/model/enrollment_course_model.dart';

class EnrollCoursesGridViewItem extends StatelessWidget {
  const EnrollCoursesGridViewItem({
    super.key,
    required this.course,
  });

  final EnrollmentCourseModel course;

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
              imgUrl: course.courseImage ?? '',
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
                title: course.courseName,
                description: course.courseDescription ?? '',
                rating: course.courseReview,
                studentCount: course.traineeCount,
                courseSemester: course.courseSemester,
              ),
            ),
          )
        ],
      ),
    );
  }
}
