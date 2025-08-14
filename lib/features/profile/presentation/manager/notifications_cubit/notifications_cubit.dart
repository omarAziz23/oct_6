import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/profile/data/models/notification_model/lecture_notification/lecture_notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_model.dart';
import 'package:october_6/features/profile/data/models/notification_model/notification/notification_request.dart';
import 'package:october_6/features/profile/data/models/notification_model/update_notification/update_notification_status_request.dart';
import 'package:october_6/features/profile/data/models/notification_model/update_notification/update_notification_status_response.dart';
import 'package:october_6/features/profile/data/repo/profile_repo.dart';

part 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(this.profileRepo) : super(const NotificationsState());
  final ProfileRepo profileRepo;

  void changeNotificationsTab(int index) {
    emit(
      state.copyWith(
        notificationsTabIndex: index,
      ),
    );
  }

  late LectureNotificationModel tappedLectureNotification;
  //final String studentCode = '1215888';
  final String studentCode = SharedPrefHelper.getString(key: SharedPrefKeys.code);

  // Notification Count
  Future<void> getLectureNotificationCount() async {
    emit(
      state.copyWith(
        lectureNotificationsCountStatus: LectureNotificationsCountStatus.loading,
      ),
    );
    final result = await profileRepo.getLectureNotificationCount();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            errorMessage: failure.errorMessage,
            lectureNotificationsCountStatus: LectureNotificationsCountStatus.failure,
          ),
        );
      },
      (notificationCount) {
        emit(
          state.copyWith(
            lectureNotificationsCount: notificationCount,
            lecturesCount: notificationCount,
            lectureNotificationsCountStatus: LectureNotificationsCountStatus.success,
          ),
        );
      },
    );
  }

  Future<void> getAccountsNotificationCount() async {
    emit(
      state.copyWith(
        accountsNotificationsCountStatus: AccountsNotificationsCountStatus.loading,
      ),
    );
    final result = await profileRepo.getNotificationCount(
      request: NotificationRequest(type: '1', code: studentCode),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            errorMessage: failure.errorMessage,
            accountsNotificationsCountStatus: AccountsNotificationsCountStatus.failure,
          ),
        );
      },
      (notificationCount) {
        emit(
          state.copyWith(
            accountsNotificationsCount: notificationCount,
            accountsCount: notificationCount,
            accountsNotificationsCountStatus: AccountsNotificationsCountStatus.success,
          ),
        );
      },
    );
  }

  Future<void> getCentersNotificationCount() async {
    emit(
      state.copyWith(
        centersNotificationsCountStatus: CentersNotificationsCountStatus.loading,
      ),
    );
    final result = await profileRepo.getNotificationCount(
      request: NotificationRequest(type: '2', code: studentCode),
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            errorMessage: failure.errorMessage,
            centersNotificationsCountStatus: CentersNotificationsCountStatus.failure,
          ),
        );
      },
      (notificationCount) {
        emit(
          state.copyWith(
            centersNotificationsCount: notificationCount,
            centersCount: notificationCount,
            centersNotificationsCountStatus: CentersNotificationsCountStatus.success,
          ),
        );
      },
    );
  }

  // Notifications Tabs
  Future<void> getLectureNotification() async {
    emit(
      state.copyWith(
        lectureNotificationsStatus: LectureNotificationsStatus.loading,
      ),
    );
    final result = await profileRepo.getLectureNotifications();
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            errorMessage: failure.errorMessage,
            lectureNotificationsStatus: LectureNotificationsStatus.failure,
          ),
        );
      },
      (notifications) {
        emit(
          state.copyWith(
            lectureNotifications: notifications,
            lectureNotificationsStatus: LectureNotificationsStatus.success,
          ),
        );
      },
    );
  }

  Future<void> getNotification({required NotificationRequest request}) async {
    emit(
      state.copyWith(
        notificationsStatus: NotificationsStatus.loading,
      ),
    );
    final result = await profileRepo.getNotification(request: request);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            errorMessage: failure.errorMessage,
            notificationsStatus: NotificationsStatus.failure,
          ),
        );
      },
      (notifications) {
        emit(
          state.copyWith(
            notifications: notifications,
            notificationsStatus: NotificationsStatus.success,
          ),
        );
      },
    );
  }

  // Update Notification Status
  Future<void> updateNotificationStatus({required UpdateNotificationStatusRequest request}) async {
    emit(
      state.copyWith(
        updateNotificationStatus: UpdateNotificationStatus.loading,
      ),
    );
    final result = await profileRepo.changeNotificationStatus(request: request);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            errorMessage: failure.errorMessage,
            updateNotificationStatus: UpdateNotificationStatus.failure,
          ),
        );
      },
      (status) {
        emit(
          state.copyWith(
            updateNotificationStatusResponse: status,
            updateNotificationStatus: UpdateNotificationStatus.success,
          ),
        );
      },
    );
  }

  Future<void> updateLectureNotificationStatus({required String id}) async {
    emit(
      state.copyWith(
        updateLectureNotificationStatus: UpdateLectureNotificationStatus.loading,
      ),
    );
    final result = await profileRepo.updateLectureNotifications(id: id);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            errorMessage: failure.errorMessage,
            updateLectureNotificationStatus: UpdateLectureNotificationStatus.failure,
          ),
        );
      },
      (status) {
        emit(
          state.copyWith(
            updateLectureNotificationStatus: UpdateLectureNotificationStatus.success,
          ),
        );
      },
    );
  }
}
