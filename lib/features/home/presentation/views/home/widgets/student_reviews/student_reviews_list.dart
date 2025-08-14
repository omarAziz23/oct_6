import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:october_6/features/home/data/models/review_model.dart';
import 'package:october_6/features/home/presentation/views/home/widgets/student_reviews/student_reviews_list_item.dart';

class StudentReviewsList extends StatelessWidget {
  const StudentReviewsList({
    super.key,
    required this.reviews,
  });

  final List<ReviewsModel> reviews;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 165.h,
      child: ListView.separated(
        itemCount: reviews.length,
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        separatorBuilder: (context, index) => 16.horizontalSpace,
        itemBuilder: (context, index) {
          return ReviewListItem(
            review: reviews[index],
          );
        },
      ),
    );
  }
}
