part of 'courses_cubit.dart';

@immutable
sealed class CoursesState {}

final class CoursesInitial extends CoursesState {}

final class CourseCategoryLoading extends CoursesState {}

final class CourseCategorySuccess extends CoursesState {
  final List<CourseCategoryModel> courseCategories;

  CourseCategorySuccess({required this.courseCategories});
}

final class CourseCategoryFailure extends CoursesState {
  final String errorMessage;

  CourseCategoryFailure({required this.errorMessage});
}

final class GuestCategoryLoading extends CoursesState {}

final class GuestCategorySuccess extends CoursesState {
  final GuestCategory category;

  GuestCategorySuccess({required this.category});
}

final class GuestCategoryFailure extends CoursesState {
  final String errorMessage;

  GuestCategoryFailure({required this.errorMessage});
}

final class SemestersLoading extends CoursesState {}

final class SemestersSuccess extends CoursesState {
  final List<Semester> semesters;

  SemestersSuccess({required this.semesters});
}

final class SemestersFailure extends CoursesState {
  final String errorMessage;

  SemestersFailure({required this.errorMessage});
}
