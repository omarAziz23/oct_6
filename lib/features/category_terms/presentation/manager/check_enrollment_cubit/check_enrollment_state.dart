part of 'check_enrollment_cubit.dart';

@immutable
sealed class CheckEnrollmentState {}

final class CheckEnrollmentInitial extends CheckEnrollmentState {}

final class CheckCourseEnrollLoading extends CheckEnrollmentState {}

final class CheckCourseEnrollSuccess extends CheckEnrollmentState {
  final CheckEnrollmentCourseModel enrollment;

  CheckCourseEnrollSuccess({required this.enrollment});
}

final class CheckCourseEnrollFailure extends CheckEnrollmentState {
  final String errorMessage;

  CheckCourseEnrollFailure({required this.errorMessage});
}
