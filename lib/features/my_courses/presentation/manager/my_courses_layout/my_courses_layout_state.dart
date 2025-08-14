part of 'my_courses_layout_cubit.dart';

@immutable
sealed class MyCoursesLayoutState {}

final class MyCoursesLayoutInitial extends MyCoursesLayoutState {}

final class LayoutUpdated extends MyCoursesLayoutState {}

final class SelectedTabUpdated extends MyCoursesLayoutState {}
