import 'package:flutter/material.dart';
import 'package:october_6/core/helpers/helper_methods.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/add_comment/add_comment_button.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/reviews/category_term_reviews_filter.dart';
import 'package:october_6/features/category_terms/presentation/views/category_term_details/widgets/reviews/category_term_student_reviews_list.dart';
import 'package:sliver_tools/sliver_tools.dart';

class CategoryTermStudentReview extends StatelessWidget {
  const CategoryTermStudentReview({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiSliver(
      children: [
        const CategoryTermReviewsFilter(),
        isUser ? const AddCommentButton() : const SizedBox.shrink(),
        const CategoryTermStudentReviewsList(),
      ],
    );
  }
}
