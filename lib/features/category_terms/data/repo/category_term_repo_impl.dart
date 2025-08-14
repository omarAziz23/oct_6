import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_request.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/data/models/check_enrollment_course_model.dart';
import 'package:october_6/features/category_terms/data/models/coures_model.dart';
import 'package:october_6/features/category_terms/data/models/course_review/course_review_request.dart';
import 'package:october_6/features/category_terms/data/repo/category_term_repo.dart';

class CategoryTermRepoImpl implements CategoryTermRepo {
  final ApiService apiService;

  CategoryTermRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, CourseModel>> getCourseById({required String id}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getCourseById(id: id),
      );
      final CourseModel course = CourseModel.fromJson(response['data']);
      return Right(course);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, String>> registerCourseReview({required CourseReviewRequest reviewRequest}) async {
    try {
      await apiService.post(
        endpoint: ApiEndpoints.registerCourseReview,
        data: reviewRequest.toJson(),
      );
      return const Right('تم التقييم بنجاح');
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<CategoryCourse>>> getCoursesByCategorySemesterId({required CategoryCourseRequest categoryCourseRequest}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getCoursesByCategorySemesterId,
        data: categoryCourseRequest.toJson(),
      );
      final List<CategoryCourse> categoryCourse = CategoryCourse.fromJsonList(response['data']);
      return Right(categoryCourse);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, String>> updateIsFavorite({required int courseId}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.updateIsFavorite,
        data: {
          "courseId": courseId,
        },
      );
      final String data = response['data'];
      return Right(data);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, CheckEnrollmentCourseModel>> checkCourseEnroll({required String courseId}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.checkCourseEnroll(id: courseId),
      );
      final data = CheckEnrollmentCourseModel.fromJson(response);
      return Right(data);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
