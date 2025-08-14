part of 'notifications_cubit.dart';

enum LectureNotificationsCountStatus { initial, loading, success, failure}

enum LectureNotificationsStatus { initial, loading, success, failure}

enum AccountsNotificationsCountStatus { initial, loading, success, failure}

enum CentersNotificationsCountStatus { initial, loading, success, failure}

enum NotificationsStatus { initial, loading, success, failure}

enum UpdateNotificationStatus { initial, loading, success, failure}

enum UpdateLectureNotificationStatus { initial, loading, success, failure}

class NotificationsState {
  // Notification tab index
  final int notificationsTabIndex;
  // Notifications Counts
  final int lecturesCount;
  final int accountsCount;
  final int centersCount;
  // Lecture Notifications Count State
  final LectureNotificationsCountStatus lectureNotificationsCountStatus;
  final int? lectureNotificationsCount;
  // Lecture Notifications State
  final LectureNotificationsStatus lectureNotificationsStatus;
  final List<LectureNotificationModel>? lectureNotifications;
  // Accounts Notifications Count State
  final AccountsNotificationsCountStatus accountsNotificationsCountStatus;
  final int? accountsNotificationsCount;
  // Centers Notifications Count State
  final CentersNotificationsCountStatus centersNotificationsCountStatus;
  final int? centersNotificationsCount;
  // Notifications State
  final NotificationsStatus notificationsStatus;
  final List<NotificationModel>? notifications;
  // Update Notification State
  final UpdateNotificationStatus updateNotificationStatus;
  final UpdateNotificationStatusResponse? updateNotificationStatusResponse;
  // Update Lecture Notification State
  final UpdateLectureNotificationStatus updateLectureNotificationStatus;
  // General error message
  final String errorMessage;
  const NotificationsState({
    // Notification tab index
    this.notificationsTabIndex = 0,
    // Notifications Counts
    this.lecturesCount = 0,
    this.accountsCount = 0,
    this.centersCount = 0,
    // Lecture Notifications Count State
    this.lectureNotificationsCountStatus = LectureNotificationsCountStatus.initial,
    this.lectureNotificationsCount,
    // Lecture Notifications State
    this.lectureNotificationsStatus = LectureNotificationsStatus.initial,
    this.lectureNotifications,
    //Accounts Notifications Count State
    this.accountsNotificationsCountStatus = AccountsNotificationsCountStatus.initial,
    this.accountsNotificationsCount,
    // Accounts Notifications State
    this.notificationsStatus = NotificationsStatus.initial,
    this.notifications,
    // Centers Notifications Count State
    this.centersNotificationsCountStatus = CentersNotificationsCountStatus.initial,
    this.centersNotificationsCount,
    // Update Notification State
    this.updateNotificationStatus = UpdateNotificationStatus.initial,
    this.updateNotificationStatusResponse,
    // Update Lecture Notification State
    this.updateLectureNotificationStatus = UpdateLectureNotificationStatus.initial,
    // General error message
    this.errorMessage = '',
  });

  NotificationsState copyWith({
    // Notification tab index
    int? notificationsTabIndex,
    // Notifications Counts
    int? lecturesCount,
    int? accountsCount,
    int? centersCount,
    // Lecture Notifications Count State
    LectureNotificationsCountStatus? lectureNotificationsCountStatus,
    int? lectureNotificationsCount,
    // Lecture Notifications State
    LectureNotificationsStatus? lectureNotificationsStatus,
    List<LectureNotificationModel>? lectureNotifications,
    // Accounts Notifications Count State
    AccountsNotificationsCountStatus? accountsNotificationsCountStatus,
    int? accountsNotificationsCount,
    // Centers Notifications Count State
    CentersNotificationsCountStatus? centersNotificationsCountStatus,
    int? centersNotificationsCount,
    // Notifications State
    NotificationsStatus? notificationsStatus,
    List<NotificationModel>? notifications,
    // Update Notification State
    UpdateNotificationStatus? updateNotificationStatus,
    UpdateNotificationStatusResponse? updateNotificationStatusResponse,
    // Update Lecture Notification State
    UpdateLectureNotificationStatus? updateLectureNotificationStatus,
    // General error message
    String? errorMessage,
  }) {
    return NotificationsState(
      // Notification tab index
      notificationsTabIndex: notificationsTabIndex ?? this.notificationsTabIndex,
      // Notifications Counts
      lecturesCount: lecturesCount ?? this.lecturesCount,
      accountsCount: accountsCount ?? this.accountsCount,
      centersCount: centersCount ?? this.centersCount,
      // Lecture Notifications Count State
      lectureNotificationsCountStatus: lectureNotificationsCountStatus ?? this.lectureNotificationsCountStatus,
      lectureNotificationsCount: lectureNotificationsCount ?? this.lectureNotificationsCount,
      // Lecture Notifications State
      lectureNotificationsStatus: lectureNotificationsStatus ?? this.lectureNotificationsStatus,
      lectureNotifications: lectureNotifications ?? this.lectureNotifications,
      // Accounts Notifications Count State
      accountsNotificationsCountStatus: accountsNotificationsCountStatus ?? this.accountsNotificationsCountStatus,
      accountsNotificationsCount: accountsNotificationsCount ?? this.accountsNotificationsCount,
      // Centers Notifications Count State
      centersNotificationsCountStatus: centersNotificationsCountStatus ?? this.centersNotificationsCountStatus,
      centersNotificationsCount: centersNotificationsCount ?? this.centersNotificationsCount,
      // Notifications State
      notificationsStatus: notificationsStatus ?? this.notificationsStatus,
      notifications: notifications ?? this.notifications,
      // Update Notification State
      updateNotificationStatus: updateNotificationStatus ?? this.updateNotificationStatus,
      updateNotificationStatusResponse: updateNotificationStatusResponse ?? this.updateNotificationStatusResponse,
      // Update Lecture Notification State
      updateLectureNotificationStatus: updateLectureNotificationStatus ?? this.updateLectureNotificationStatus,
      // General error message
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
