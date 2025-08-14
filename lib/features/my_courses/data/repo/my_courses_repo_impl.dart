import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/my_courses/data/model/drop_down_data_model.dart';
import 'package:october_6/features/my_courses/data/model/enrollment_course_model.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_model.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_request.dart';
import 'package:october_6/features/my_courses/data/model/register_new_client/register_new_client_request.dart';
import 'package:october_6/features/my_courses/data/repo/my_courses_repo.dart';

class MyCoursesRepoImpl extends MyCoursesRepo {
  final ApiService apiService;

  MyCoursesRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, DropDownDataModel>> getDropDownData() async {
    try {
      final response = await apiService.post(
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        endpoint: ApiEndpoints.getDropDownData,
        data: {},
        customToken: '_633002641t7zAwTTtVk',
      );
      final DropDownDataModel dropDownDataModel = DropDownDataModel.fromJson(response['data']);
      return Right(dropDownDataModel);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> registerNewClient({required RegisterNewClientRequest registerNewClientRequest}) async {
    try {
      await apiService.post(
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        endpoint: ApiEndpoints.registerNewClient,
        data: registerNewClientRequest.toJson(),
        customToken: '_633002641t7zAwTTtVk',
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

  @override
  Future<Either<Failure, List<EnrollmentCourseModel>>> getEnrollCourses({required int pageNumber, required int pageSize}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getEnrollCourses,
        data: {
          'pageNumber': pageNumber,
          'pageSize': pageSize,
        },
      );
      final List<EnrollmentCourseModel> enrollCourses = EnrollmentCourseModel.fromJsonList(response['data']);
      return Right(enrollCourses);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<PendingPaymentModel>>> getPendingPayment({required PendingPaymentRequestModel request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getClientPendingPayments,
        data: request.toJson(),
      );
      final List<PendingPaymentModel> pendingPayments = PendingPaymentModel.fromJsonList(
        response['data'],
      );
      return Right(pendingPayments);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<OnlineCourseModel>>> getOnlineCourses({required int pageNumber, required int pageSize}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getOnlineEnrollCourses,
        data: {
          'pageNumber': pageNumber,
          'pageSize': pageSize,
        },
      );
      final List<OnlineCourseModel> onlineCourses = OnlineCourseModel.fromJsonList(response['data']);
      return Right(onlineCourses);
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
}
