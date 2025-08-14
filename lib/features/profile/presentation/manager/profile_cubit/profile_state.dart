part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

final class ProfileInitial extends ProfileState {}

final class UpdateQuestionsTab extends ProfileState {}

final class ResultLoading extends ProfileState {}

final class ResultSuccess extends ProfileState {
  final ResultResponse results;

  ResultSuccess({required this.results});
}

final class ResultFailure extends ProfileState {
  final String errorMessage;

  ResultFailure({required this.errorMessage});
}

final class ChangePasswordLoading extends ProfileState {}

final class ChangePasswordSuccess extends ProfileState {}

final class ChangePasswordFailure extends ProfileState {
  final String errorMessage;

  ChangePasswordFailure({required this.errorMessage});
}

final class ProfileLoading extends ProfileState {}

final class ProfileSuccess extends ProfileState {
  final UserModel userProfile;

  ProfileSuccess({required this.userProfile});
}

final class ProfileFailure extends ProfileState {
  final String errorMessage;

  ProfileFailure({required this.errorMessage});
}

final class FavoriteCoursesLoading extends ProfileState {}

final class FavoriteCoursesSuccess extends ProfileState {
  final List<FavoriteCourseModel> favoriteCourses;

  FavoriteCoursesSuccess({required this.favoriteCourses});
}

final class FavoriteCoursesFailure extends ProfileState {
  final String errorMessage;

  FavoriteCoursesFailure({required this.errorMessage});
}
