import 'package:october_6/features/courses/data/models/semesters.dart';

class CategoryCoursesArgs {
  final int categoryId;
  final Semester semester;

  CategoryCoursesArgs({
    required this.categoryId,
    required this.semester,
  });
}
