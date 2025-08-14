import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/courses/data/models/semesters.dart';
import 'package:october_6/features/courses/data/models/user_category_model.dart';
import 'package:october_6/features/courses/data/repo/courses_repo.dart';

class CoursesRepoImpl implements CoursesRepo {
  final ApiService apiService;

  CoursesRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, List<CourseCategoryModel>>> getCategoriesByType() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getCategoriesByType,
      );
      final List<CourseCategoryModel> categories = CourseCategoryModel.fromJsonList(
        response['data'],
      );
      return Right(categories);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, GuestCategory>> getCategoryForGuest({required String id}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getCategoryForGuest(id: id),
      );
      final GuestCategory guestCategory = GuestCategory.fromJson(response['data']);
      return Right(guestCategory);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, UserCategoryModel>> getCategoryForUser({required String id}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getCategoryForUser(id: id),
      );
      final UserCategoryModel userCategory = UserCategoryModel.fromJson(response['data']);
      return Right(userCategory);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<Semester>>> getSemesters() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getSemester,
      );
      final List<Semester> semesters = Semester.fromJsonList(
        response['data'],
      );
      return Right(semesters);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
