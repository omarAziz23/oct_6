import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/store/data/models/best_offer_model.dart';
import 'package:october_6/features/store/data/models/course_details_model.dart';
import 'package:october_6/features/store/data/models/filters/filter_course_model.dart';
import 'package:october_6/features/store/data/models/filters/filter_result_request.dart';
import 'package:october_6/features/store/data/models/filters/filters_data.dart';
import 'package:october_6/features/store/data/models/offer_model.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_course_model.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_courses_request.dart';
import 'package:october_6/features/store/data/models/school_supply_model.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/data/models/store_order_request.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

class StoreRepoImpl implements StoreRepo {
  final ApiService apiService;

  StoreRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, List<OfferModel>>> getOffers() async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getOffers,
        data: {
          "pageNumber": 1,
          "pageSize": 100,
        },
      );
      final List<OfferModel> offers = OfferModel.fromJsonList(response['data']);
      return Right(offers);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<StoreCategoryModel>>> getStoreCategories({required int pageNumber, required int pageSize}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getStoreCategories,
        data: {
          "pageNumber": pageNumber,
          "pageSize": pageSize,
        },
      );
      final List<StoreCategoryModel> categories = StoreCategoryModel.fromJsonList(response['data']);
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
  Future<Either<Failure, List<BestOfferModel>>> getStoreBestOffers({required int pageNumber, required int pageSize}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getStoreBestOffers,
        data: {
          "pageNumber": pageNumber,
          "pageSize": pageSize,
        },
      );
      final List<BestOfferModel> bestOffers = BestOfferModel.fromJsonList(response['data']);
      return Right(bestOffers);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<SchoolSupplyModel>>> getStoreProducts({required int pageNumber, required int pageSize}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getStoreProducts,
        data: {
          "pageNumber": pageNumber,
          "pageSize": pageSize,
        },
      );
      final List<SchoolSupplyModel> bestOffers = SchoolSupplyModel.fromJsonList(response['data']);
      return Right(bestOffers);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, FiltersData>> getStoreFilters() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getStoreFilters,
      );
      final FiltersData filters = FiltersData.fromJson(response['data']);
      return Right(filters);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, CourseDetailsModel>> getCourseDetails({required int id}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getStoreCourse(id: id.toString()),
      );
      final CourseDetailsModel courseDetails = CourseDetailsModel.fromJson(response['data']);
      return Right(courseDetails);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<RecentCourseModel>>> getRecentCourses({required RecentCoursesRequest request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getRecentCourses,
        data: request.toJson(),
      );
      final List<RecentCourseModel> recentCourses = RecentCourseModel.fromJsonList(response['data']);
      return Right(recentCourses);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, PaymentAndBranchModel>> getPaymentMethods() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getPayMethods,
      );
      final PaymentAndBranchModel paymentAndBranchModel = PaymentAndBranchModel.fromJson(response['data']);
      return Right(paymentAndBranchModel);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<FilterCourseModel>>> getFiltersCourses({required FilterResultRequest request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getFilterCourses,
        data: request.toJson(),
      );
      final List<FilterCourseModel> filteredCourses = FilterCourseModel.fromJsonList(response['data']);
      return Right(filteredCourses);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> registerStoreOrder({required StoreOrderRequest request}) async {
    try {
      await apiService.post(
        endpoint: ApiEndpoints.registerStoreOrder,
        data: request.toJson(),
      );
      return const Right(null);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
