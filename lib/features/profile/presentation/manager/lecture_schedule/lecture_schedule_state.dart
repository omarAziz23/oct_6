part of 'lecture_schedule_cubit.dart';

@immutable
sealed class LectureScheduleState {}

final class LectureScheduleInitial extends LectureScheduleState {}

final class LectureScheduleLoading extends LectureScheduleState {}

final class LectureScheduleSuccess extends LectureScheduleState {
  final int currentPage;
  final int startingIndex;
  final List<TableDay> paginatedDays;
  final int totalItems;
  final int pageSize;
  final LectureScheduleModel lectureSchedule;

  LectureScheduleSuccess({
    required this.currentPage,
    required this.startingIndex,
    required this.paginatedDays,
    required this.totalItems,
    required this.pageSize,
    required this.lectureSchedule,
  });
}


final class LectureScheduleFailure extends LectureScheduleState {
  final String errorMessage;

  LectureScheduleFailure({required this.errorMessage});
}
