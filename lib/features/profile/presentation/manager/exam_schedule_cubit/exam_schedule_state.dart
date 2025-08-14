part of 'exam_schedule_cubit.dart';

@immutable
sealed class ExamScheduleState {}

final class ExamScheduleInitial extends ExamScheduleState {}

final class ExamScheduleLoading extends ExamScheduleState {}

final class ExamScheduleSuccess extends ExamScheduleState {
  final int currentPage;
  final int startingIndex;
  final List<ExamScheduleModel> examSchedule;
  final int totalItems;
  final int pageSize;

  ExamScheduleSuccess({
    required this.currentPage,
    required this.startingIndex,
    required this.examSchedule,
    required this.totalItems,
    required this.pageSize,
  });
}

final class ExamScheduleFailure extends ExamScheduleState {
  final String errorMessage;

  ExamScheduleFailure({required this.errorMessage});
}
