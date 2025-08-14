import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/core/helpers/extensions.dart';
import 'package:october_6/core/routing/routes.dart';
import 'package:october_6/features/profile/data/models/favorite_course_model.dart';
import 'package:october_6/features/profile/presentation/views/favorite/widgets/favorite_grid_view_item.dart';

class FavoriteGridView extends StatelessWidget {
  const FavoriteGridView({
    super.key,
    required this.favoriteCourses,
  });

  final List<FavoriteCourseModel> favoriteCourses;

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
      itemCount: favoriteCourses.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            context.pushNamed(
              Routes.categoryTermsDetails,
              arguments: favoriteCourses[index].courseId.toString(),
            );
          },
          child: FavoriteGridViewItem(
            favoriteCourse: favoriteCourses[index],
          ),
        );
      },
    );
  }
}
