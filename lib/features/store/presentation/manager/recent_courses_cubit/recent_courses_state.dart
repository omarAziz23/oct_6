part of 'recent_courses_cubit.dart';

@immutable
sealed class RecentCoursesState {}

final class RecentCoursesInitial extends RecentCoursesState {}

final class RecentCoursesLoading extends RecentCoursesState {}

final class RecentCoursesPaginationLoading extends RecentCoursesState {}

final class RecentCoursesSuccess extends RecentCoursesState {
  final List<RecentCourseModel> recentCourses;

  RecentCoursesSuccess({required this.recentCourses});
}

final class RecentCoursesFailure extends RecentCoursesState {
  final String message;

  RecentCoursesFailure({required this.message});
}
