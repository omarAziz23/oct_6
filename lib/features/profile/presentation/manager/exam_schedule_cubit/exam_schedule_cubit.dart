import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/profile/data/models/exam_schedule_model.dart';
import 'package:october_6/features/profile/data/repo/profile_repo.dart';

part 'exam_schedule_state.dart';

class ExamScheduleCubit extends Cubit<ExamScheduleState> {
  ExamScheduleCubit(this.profileRepo) : super(ExamScheduleInitial());
  final ProfileRepo profileRepo;

  late List<ExamScheduleModel> _allSchedules;

  final int pageSize = 5;
  int currentPage = 0;

  Future<void> getExamSchedule() async {
    emit(ExamScheduleLoading());
    final result = await profileRepo.getExamSchedule();
    result.fold(
      (failure) {
        emit(ExamScheduleFailure(errorMessage: failure.errorMessage));
      },
      (lectureSchedule) {
        _allSchedules = lectureSchedule;
        currentPage = 0;
        _emitPage();
      },
    );
  }

  void _emitPage() {
    final start = currentPage * pageSize;
    final end = (start + pageSize).clamp(0, _allSchedules.length);
    final pageItems = _allSchedules.sublist(start, end);

    emit(
      ExamScheduleSuccess(
        currentPage: currentPage,
        startingIndex: start,
        examSchedule: pageItems,
        totalItems: _allSchedules.length,
        pageSize: pageSize,
      ),
    );
  }

  void nextPage() {
    final maxPage = (_allSchedules.length - 1) ~/ pageSize;
    if (currentPage < maxPage) {
      currentPage++;
      _emitPage();
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      currentPage--;
      _emitPage();
    }
  }
}
