import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/home_categories/home_categories_list_item.dart';

class HomeCategoriesList extends StatelessWidget {
  const HomeCategoriesList({
    super.key,
    required this.categories,
  });

  final List<CourseCategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 304.h,
      child: ListView.separated(
        itemCount: categories.length,
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => 16.horizontalSpace,
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            borderRadius: BorderRadius.circular(29.r),
            onTap: () {
              context.pushNamed(
                Routes.categories,
                arguments: categories[index],
              );
            },
            child: HomeCategoriesListItem(
              category: categories[index],
            ),
          );
        },
      ),
    );
  }
}
