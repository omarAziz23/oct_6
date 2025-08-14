import 'package:flutter/material.dart';
import 'package:october_6/core/widgets/app_cached_network_image.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/categories_bottom_sheet.dart';

class CategoriesBody extends StatelessWidget {
  const CategoriesBody({
    super.key,
    required this.category,
  });

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AppCachedNetworkImage(
            imgUrl: category.imageLg,
          ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: CategoriesBottomSheet(category: category),
        ),
      ],
    );
  }
}
