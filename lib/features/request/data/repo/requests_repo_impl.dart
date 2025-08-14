import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/helpers/file_downloader.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/request/data/models/branch_model.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_model.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_response.dart';
import 'package:october_6/features/request/data/models/payment_system_model.dart';
import 'package:october_6/features/request/data/models/request_category.dart';
import 'package:october_6/features/request/data/models/request_reason_model.dart';
import 'package:october_6/features/request/data/models/sections_model.dart';
import 'package:october_6/features/request/data/models/student_information_model.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/data/models/union_card_model.dart';

import 'requests_repo.dart';

class RequestsRepoImpl implements RequestsRepo {
  final ApiService apiService;

  RequestsRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, StudentRequestsResponse>> getStudentRequests({required StudentRequest request, required int page}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getStudentRequests(page: page.toString()),
        data: request.toJson(),
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'language': 'ar',
        },
      );
      final StudentRequestsResponse studentRequestsResponse = StudentRequestsResponse.fromJson(response['data']);
      return Right(studentRequestsResponse);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<RequestReasonModel>>> getRequestReason({required String type}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getReasons,
        data: {
          'type': type,
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'Language': 'ar',
        },
      );
      final List<RequestReasonModel> requestReason = RequestReasonModel.fromJsonList(response['data']);

      return Right(requestReason);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, StudentInformationModel>> getStudentInformation({required String studentCode}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getStudentInformation,
        data: {
          'student_code': studentCode,
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'language': 'ar',
        },
      );
      final StudentInformationModel studentInformation = StudentInformationModel.fromJson(response['data']);
      return Right(studentInformation);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, CreateRequestResponse>> createStudentRequest({required CreateRequestModel request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.createStudentRequest,
        data: await request.toFormData(),
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'language': 'ar',
          'Content-Type': 'multipart/form-data',
        },
      );
      final CreateRequestResponse createRequestResponse = CreateRequestResponse.fromJson(response['data'][0]);
      return Right(createRequestResponse);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, String>> downloadFile({required String fileId, required Function(int, int)? onProgress}) async {
    final Uri uri = Uri.parse(fileId);
    final String fileName = uri.pathSegments.last;
    try {
      final String filePath = await FileDownloader.downloadFile(
        url: fileId,
        fileName: fileName,
        hasBaseUrl: false,
        onProgress: onProgress,
        options: Options(
          headers: {
            'Token': '_633002641t7zAwTTtVk',
          },
        ),
      );
      return Right(filePath);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<SectionsModel>>> getSections({required String studentCode}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getSections,
        data: {
          'student_code': studentCode,
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'Language': 'ar',
        },
      );
      final List<SectionsModel> sections = SectionsModel.fromJsonList(response['data']['list']);
      return Right(sections);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<UnionCardModel>>> getUnionCards({required String studentCode}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getUnionCards,
        data: {
          'student_code': studentCode,
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'Language': 'ar',
        },
      );
      final List<UnionCardModel> cards = UnionCardModel.fromJsonList(response['data']['list']);
      return Right(cards);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<PaymentSystemModel>>> getPaymentSystems({required String studentCode}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getPaymentSystem,
        data: {
          'student_code': studentCode,
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'Language': 'ar',
        },
      );
      final List<PaymentSystemModel> paymentSystems = PaymentSystemModel.fromJsonList(response['data']['list']);
      return Right(paymentSystems);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<BranchModel>>> getBranches({required String studentCode}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getBranches,
        data: {
          'student_code': studentCode,
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'Language': 'ar',
        },
      );
      final List<BranchModel> branches = BranchModel.fromJsonList(response['data']['list']);
      return Right(branches);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<RequestCategoryModel>>> getStudentCategory({required String studentCode}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getRequestCategory,
        data: {
          'student_code': studentCode,
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'Language': 'ar',
        },
      );
      final List<RequestCategoryModel> categories = RequestCategoryModel.fromJsonList(response['data']['list']);
      return Right(categories);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
