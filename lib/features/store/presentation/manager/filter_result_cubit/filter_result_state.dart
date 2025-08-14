part of 'filter_result_cubit.dart';

@immutable
sealed class FilterResultState {}

final class FilterResultInitial extends FilterResultState {}

final class FilterCoursesLoading extends FilterResultState {}

final class FilterCoursesPaginationLoading extends FilterResultState {}

final class FilterCoursesSuccess extends FilterResultState {
  final List<FilterCourseModel> filteredCourses;

  FilterCoursesSuccess({required this.filteredCourses});
}

final class FilterCoursesFailure extends FilterResultState {
  final String message;

  FilterCoursesFailure({required this.message});
}
