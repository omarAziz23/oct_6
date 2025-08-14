import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/presentation/views/category_courses/widgets/courses_list/category_courses_list_view_item.dart';

class CategoryCoursesListView extends StatelessWidget {
  const CategoryCoursesListView({super.key, required this.categoryCourses});

  final List<CategoryCourse> categoryCourses;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      separatorBuilder: (context, index) => 8.verticalSpace,
      itemCount: categoryCourses.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            context.pushNamed(
              Routes.categoryTermsDetails,
              arguments: categoryCourses[index].id.toString(),
            );
          },
          child: CoursesListViewItem(
            categoryCourse: categoryCourses[index],
          ),
        );
      },
    );
  }
}
