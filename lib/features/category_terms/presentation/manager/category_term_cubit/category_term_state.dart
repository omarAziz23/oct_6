part of 'category_term_cubit.dart';

@immutable
sealed class CategoryTermState {}

final class CategoryTermsInitial extends CategoryTermState {}

final class DetailsTabChanged extends CategoryTermState {}

final class FilterIndexUpdated extends CategoryTermState {}

final class CoursesLoading extends CategoryTermState {}

final class CoursesSuccess extends CategoryTermState {
  final List<CategoryCourse> courses;

  CoursesSuccess({required this.courses});
}

final class CoursesFailure extends CategoryTermState {
  final String errorMessage;

  CoursesFailure({required this.errorMessage});
}

final class CategoryCourseLoading extends CategoryTermState {}

final class CategoryCourseSuccess extends CategoryTermState {
  final CourseModel course;

  CategoryCourseSuccess({required this.course});
}

final class CategoryCourseFailure extends CategoryTermState {
  final String errorMessage;

  CategoryCourseFailure({required this.errorMessage});
}

final class RegisterReviewLoading extends CategoryTermState {}

final class RegisterReviewSuccess extends CategoryTermState {}

final class RegisterReviewFailure extends CategoryTermState {
  final String errorMessage;

  RegisterReviewFailure({required this.errorMessage});
}

final class UpdateIsFavoriteLoading extends CategoryTermState {}

final class UpdateIsFavoriteSuccess extends CategoryTermState {
  final String successMessage;

  UpdateIsFavoriteSuccess({required this.successMessage});
}

final class UpdateIsFavoriteFailure extends CategoryTermState {
  final String errorMessage;

  UpdateIsFavoriteFailure({required this.errorMessage});
}


