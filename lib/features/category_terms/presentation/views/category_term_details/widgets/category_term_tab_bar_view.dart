import 'package:flutter/material.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_description.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/category_term_properties.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/reviews/category_term_student_review.dart';

class CategoryTermTabBarView extends StatelessWidget {
  final int index;
  const CategoryTermTabBarView({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return switch (index) {
      0 => const CategoryTermProperties(),
      1 => const CategoryTermDescription(),
      2 => const CategoryTermStudentReview(),
      _ => const SliverToBoxAdapter(child: SizedBox.shrink()),
    };
  }
}
