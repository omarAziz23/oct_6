import 'package:flutter/material.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/student_reviews/student_reviews_bloc_builder.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/student_reviews/student_reviews_header.dart';

class StudentsReviews extends StatelessWidget {
  const StudentsReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        StudentReviewsHeader(),
        StudentReviewsBlocBuilder(),
      ],
    );
  }
}

