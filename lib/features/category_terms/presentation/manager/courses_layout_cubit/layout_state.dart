part of 'layout_cubit.dart';

@immutable
sealed class CoursesLayoutState {}

final class LayoutInitial extends CoursesLayoutState {}
final class LayoutUpdated extends CoursesLayoutState {}
