import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/profile/data/models/change_password/change_password_request.dart';
import 'package:october_6/features/profile/data/models/favorite_course_model.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/lecture_notification/lecture_notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_request.dart';
import 'package:october_6/features/profile/data/models/notification_model/update_notification/update_notification_status_request.dart';
import 'package:october_6/features/profile/data/models/notification_model/update_notification/update_notification_status_response.dart';
import 'package:october_6/features/profile/data/models/profile_model.dart';
import 'package:october_6/features/profile/data/models/result_model/result_request.dart';
import 'package:october_6/features/profile/data/models/result_model/result_response.dart';

abstract class ProfileRepo {
  Future<Either<Failure, UserModel>> getProfile();
  Future<Either<Failure, int>> getLectureNotificationCount();
  Future<Either<Failure, int>> getNotificationCount({required NotificationRequest request});
  Future<Either<Failure, List<NotificationModel>>> getNotification({required NotificationRequest request});
  Future<Either<Failure, UpdateNotificationStatusResponse>> changeNotificationStatus({required UpdateNotificationStatusRequest request});
  Future<Either<Failure, List<LectureNotificationModel>>> getLectureNotifications();
  Future<Either<Failure, void>> updateLectureNotifications({required String id});
  Future<Either<Failure, LectureScheduleModel>> getLectureSchedule();
  Future<Either<Failure, List<ExamScheduleModel>>> getExamSchedule();
  Future<Either<Failure, ResultResponse>> getResults({required ResultRequest request});
  Future<Either<Failure, void>> changePassword({required ChangePasswordRequest request});
  Future<Either<Failure, List<FavoriteCourseModel>>> getFavorites();
}
