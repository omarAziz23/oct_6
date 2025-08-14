part of 'app_cubit.dart';

@immutable
sealed class AppState {}

final class AppInitial extends AppState {}

final class ThemeChanged extends AppState {}

final class AppNavIndexChanged extends AppState {}

final class NotificationLoading extends AppState {}

final class NotificationSuccess extends AppState {
  final int notificationsCount;

  NotificationSuccess({required this.notificationsCount});
}

final class NotificationFailure extends AppState {}

final class NotificationTapped extends AppState {}
