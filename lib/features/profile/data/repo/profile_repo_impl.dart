import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/profile/data/models/change_password/change_password_request.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';
import 'package:october_6/features/profile/data/models/favorite_course_model.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/lecture_notification/lecture_notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_request.dart';
import 'package:october_6/features/profile/data/models/notification_model/update_notification/update_notification_status_request.dart';
import 'package:october_6/features/profile/data/models/notification_model/update_notification/update_notification_status_response.dart';
import 'package:october_6/features/profile/data/models/profile_model.dart';
import 'package:october_6/features/profile/data/models/result_model/result_request.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';
import 'package:october_6/features/profile/data/repo/profile_repo.dart';

class ProfileRepoImpl extends ProfileRepo {
  final ApiService apiService;

  ProfileRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, UserModel>> getProfile() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getProfile,
      );
      final UserModel user = UserModel.fromJson(response['data']);
      return Right(user);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, int>> getLectureNotificationCount() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getLectureNotificationCount,
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final int notificationCount = data;
      return Right(notificationCount);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, int>> getNotificationCount({required NotificationRequest request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getNotificationsCount,
        data: request.toJson(),
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final int notificationCount = data;
      return Right(notificationCount);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<LectureNotificationModel>>> getLectureNotifications() async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getLectureNotifications,
        data: {},
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final List<LectureNotificationModel> notifications = LectureNotificationModel.fromJsonList(data);
      return Right(notifications);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<NotificationModel>>> getNotification({required NotificationRequest request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getNotifications,
        data: request.toJson(),
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
        extraHeaders: {
          'Language': 'ar',
        },
      );
      final List<NotificationModel> notifications = NotificationModel.fromJsonList(response['data']['list']);
      return Right(notifications);
    } catch (e) {
      if (e is DioException) {
        // If it's a 400 with an errors array, pull out the "value" fields
        final resp = e.response?.data;
        if (resp is Map && resp['errors'] is List) {
          final List list = resp['errors'] as List;
          // Join multiple errors if you want, or just take the first
          final messages = list.map((err) => err['value']?.toString() ?? '').where((msg) => msg.isNotEmpty).toList();
          final combined = messages.join('\n');
          return Left(ServerFailure(combined));
        }
        // Otherwise treat as a generic server failure
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, UpdateNotificationStatusResponse>> changeNotificationStatus({required UpdateNotificationStatusRequest request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.changeNotificationStatus,
        data: request.toJson(),
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
      );
      final UpdateNotificationStatusResponse notifications = UpdateNotificationStatusResponse.fromJson(response['data'][0]);
      return Right(notifications);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> updateLectureNotifications({required String id}) async {
    try {
      await apiService.post(
        endpoint: ApiEndpoints.updateLectureNotification(id: id),
        data: {},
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
  Future<Either<Failure, LectureScheduleModel>> getLectureSchedule() async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getLectureScheduleTable,
        data: {
          "student_code": SharedPrefHelper.getString(key: SharedPrefKeys.code),
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
      );
      final data = response['data'];
      final LectureScheduleModel lectureSchedule = LectureScheduleModel.fromJson(data);
      return Right(lectureSchedule);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<ExamScheduleModel>>> getExamSchedule() async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.getExamScheduleTable,
        data: {
          "student_code": SharedPrefHelper.getString(key: SharedPrefKeys.code),
        },
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        customToken: '_633002641t7zAwTTtVk',
      );
      final data = response['data'];
      final List<ExamScheduleModel> examSchedule = ExamScheduleModel.fromJsonList(data);
      return Right(examSchedule);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, ResultResponse>> getResults({required ResultRequest request}) async {
    try {
      final response = await apiService.post(
        customBaseUrl: ApiEndpoints.registerBaseUrl,
        endpoint: ApiEndpoints.getResult,
        data: request.toJson(),
        customToken: '_633002641t7zAwTTtVk',
      );
      final ResultResponse result = ResultResponse.fromJson(response['data']);
      return Right(result);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> changePassword({required ChangePasswordRequest request}) async {
    try {
      await apiService.post(
        endpoint: ApiEndpoints.changePassword,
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

  @override
  Future<Either<Failure, List<FavoriteCourseModel>>> getFavorites() async {
    try {
      final response = await apiService.post(endpoint: ApiEndpoints.getFavoriteCourses, data: {});
      final List<FavoriteCourseModel> courses = FavoriteCourseModel.fromJsonList(response['data']);
      return Right(courses);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
