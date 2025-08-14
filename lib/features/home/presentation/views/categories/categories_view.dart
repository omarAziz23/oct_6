import 'package:flutter/material.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/widgets/custom_app_bar.dart';
import 'package:october_6/features/home/presentation/views/categories/widgets/categories_body.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key, required this.category});

  final CourseCategoryModel category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: category.name,
      ),
      body: CategoriesBody(
        category: category,
      ),
    );
  }
}
