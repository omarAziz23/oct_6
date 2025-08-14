import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';
import 'package:october_6/features/home/data/models/count_statistics.dart';
import 'package:october_6/features/home/data/models/review_model.dart';
import 'package:october_6/features/home/data/repos/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  final ApiService apiService;

  HomeRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, CountStatistics>> getCountStatistics() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getCountStatistics,
      );
      final CountStatistics countStatistics = CountStatistics.fromJson(response['data']);
      return Right(countStatistics);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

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
  Future<Either<Failure, List<AcademyVideoModel>>> getAcademyVideos({required int videoType}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getAcademyVideos,
        data: {
          'videoType': videoType,
        },
      );
      final List<AcademyVideoModel> academyVideos = AcademyVideoModel.fromJsonList(response['data']);
      return Right(academyVideos);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<ReviewsModel>>> getReviewsList() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getReviewsList,
      );
      final List<ReviewsModel> reviews = ReviewsModel.fromJsonList(
        response['data'],
      );
      return Right(reviews);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
