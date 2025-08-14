part of 'my_courses_cubit.dart';

@immutable
sealed class MyCoursesState {}

final class RegisterInitial extends MyCoursesState {}

final class DropDownDataLoading extends MyCoursesState {}

final class DropDownDataSuccess extends MyCoursesState {
  final DropDownDataModel dropDownDataModel;

  DropDownDataSuccess({required this.dropDownDataModel});
}

final class DropDownDataFailure extends MyCoursesState {
  final String errorMessage;

  DropDownDataFailure({required this.errorMessage});
}

final class RegisterLoading extends MyCoursesState {}

final class RegisterSuccess extends MyCoursesState {}

final class RegisterFailure extends MyCoursesState {
  final String errorMessage;

  RegisterFailure({required this.errorMessage});
}

final class EnrollmentCoursesLoading extends MyCoursesState {}

final class EnrollmentCoursesPaginationLoading extends MyCoursesState {}

final class EnrollmentCoursesSuccess extends MyCoursesState {}

final class EnrollmentCoursesFailure extends MyCoursesState {
  final String errorMessage;

  EnrollmentCoursesFailure({required this.errorMessage});
}

final class PendingPaymentsLoading extends MyCoursesState {}

final class PendingPaymentsPaginationLoading extends MyCoursesState {}

final class PendingPaymentsSuccess extends MyCoursesState {}

final class PendingPaymentsFailure extends MyCoursesState {
  final String errorMessage;

  PendingPaymentsFailure({required this.errorMessage});
}

final class OnlineCoursesLoading extends MyCoursesState {}

final class OnlineCoursesPaginationLoading extends MyCoursesState {}

final class OnlineCoursesSuccess extends MyCoursesState {}

final class OnlineCoursesFailure extends MyCoursesState {
  final String errorMessage;

  OnlineCoursesFailure({required this.errorMessage});
}

final class UpdateIsFavoriteLoading extends MyCoursesState {
  final int loadingIndex;

  UpdateIsFavoriteLoading(this.loadingIndex);
}

final class UpdateIsFavoriteSuccess extends MyCoursesState {
  final String successMessage;
  final int index;

  UpdateIsFavoriteSuccess({
    required this.successMessage,
    required this.index,
  });
}

final class UpdateIsFavoriteFailure extends MyCoursesState {
  final String errorMessage;
  final int index;

  UpdateIsFavoriteFailure({
    required this.errorMessage,
    required this.index,
  });
}
