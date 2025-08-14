import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/profile/data/models/lecture_schedule_model.dart';
import 'package:october_6/features/profile/data/repo/profile_repo.dart';

part 'lecture_schedule_state.dart';

class LectureScheduleCubit extends Cubit<LectureScheduleState> {
  LectureScheduleCubit(this.profileRepo) : super(LectureScheduleInitial());

  final ProfileRepo profileRepo;
  late LectureScheduleModel lectureSchedule;

  late List<TableDay> tableDays;

  final int pageSize = 5;
  int currentPage = 0;

  Future<void> getLectureSchedule() async {
    emit(LectureScheduleLoading());
    final result = await profileRepo.getLectureSchedule();
    result.fold(
      (failure) {
        emit(LectureScheduleFailure(errorMessage: failure.errorMessage));
      },
      (lectureSchedule) {
        this.lectureSchedule = lectureSchedule;
        tableDays = lectureSchedule.tableDays;
        currentPage = 0;
        _emitPage();
      },
    );
  }

  void _emitPage() {
    final start = currentPage * pageSize;
    final end = (start + pageSize).clamp(0, tableDays.length);
    final pageItems = tableDays.sublist(start, end);

    emit(
      LectureScheduleSuccess(
        currentPage: currentPage,
        startingIndex: start,
        paginatedDays: pageItems,
        totalItems: tableDays.length,
        pageSize: pageSize,
        lectureSchedule: lectureSchedule,
      ),
    );
  }

  void nextPage() {
    final maxPage = (tableDays.length - 1) ~/ pageSize;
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
