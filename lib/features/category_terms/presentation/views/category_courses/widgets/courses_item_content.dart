import 'package:flutter/material.dart';
import 'package:october_6/core/resources/styles.dart';
import 'package:october_6/features/category_terms/presentation/views/widgets/student_count_and_rating_star.dart';

class CoursesItemContent extends StatelessWidget {
  const CoursesItemContent({
    super.key,
    this.itemSize,
    required this.title,
    required this.description,
    this.courseCategory,
    this.courseSemester,
    required this.rating,
    required this.studentCount,
  });

  final String title;
  final String description;
  final String? courseCategory;
  final String? courseSemester;
  final int rating;
  final int studentCount;
  final double? itemSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyles.styleH1Bold12(context),
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
        ),
        Text(
          description,
          style: TextStyles.styleSubtitleMedium10(context),
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
        ),
        if (courseCategory != null)
          Text(
            courseCategory!,
            style: TextStyles.styleSubtitleMedium10(context),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        if (courseSemester != null)
          Text(
            courseSemester!,
            style: TextStyles.styleSubtitleMedium10(context),
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        StudentCountAndRating(
          itemSize: itemSize,
          rating: rating.toDouble(),
          studentCount: studentCount,
        )
      ],
    );
  }
}
