import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_request.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/data/models/check_enrollment_course_model.dart';
import 'package:october_6/features/category_terms/data/models/coures_model.dart';
import 'package:october_6/features/category_terms/data/models/course_review/course_review_request.dart';

abstract class CategoryTermRepo {
  Future<Either<Failure, CourseModel>> getCourseById({required String id});

  Future<Either<Failure, String>> registerCourseReview({required CourseReviewRequest reviewRequest});

  Future<Either<Failure, List<CategoryCourse>>> getCoursesByCategorySemesterId({required CategoryCourseRequest categoryCourseRequest});

  Future<Either<Failure, String>> updateIsFavorite({required int courseId});

  Future<Either<Failure, CheckEnrollmentCourseModel>> checkCourseEnroll({required String courseId});
}
