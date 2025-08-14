import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_grid/category_courses_grid_view_item.dart';

class CategoryCoursesGridView extends StatelessWidget {
  const CategoryCoursesGridView({
    super.key,
    required this.categoryCourses,
  });

  final List<CategoryCourse> categoryCourses;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8.h,
        crossAxisSpacing: 8.w,
        childAspectRatio: 176.5.w / 240.75.h,
      ),
      padding: EdgeInsets.symmetric(
        vertical: 16.h,
        horizontal: 16.w,
      ),
      itemCount: categoryCourses.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            context.pushNamed(
              Routes.categoryTermsDetails,
              arguments: categoryCourses[index].id.toString(),
            );
          },
          child: CategoryCoursesGridViewItem(
            categoryCourse: categoryCourses[index],
          ),
        );
      },
    );
  }
}
