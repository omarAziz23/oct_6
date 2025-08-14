import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_course_model.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_courses_request.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'recent_courses_state.dart';

class RecentCoursesCubit extends Cubit<RecentCoursesState> {
  RecentCoursesCubit(this.storeRepo) : super(RecentCoursesInitial());
  final StoreRepo storeRepo;
  int pageNumber = 1;
  final int pageSize = 20;
  bool hasMore = true;
  List<RecentCourseModel> recentCourses = [];

  Future<void> getRecentCourses({required int categoryId, bool reset = false}) async {
    if (reset) {
      pageNumber = 1;
      hasMore = true;
      recentCourses.clear();
      emit(RecentCoursesLoading());
    } else {
      emit(RecentCoursesPaginationLoading());
    }

    final result = await storeRepo.getRecentCourses(
      request: RecentCoursesRequest(
        pageNumber: pageNumber,
        pageSize: pageSize,
        categoryId: [categoryId],
      ),
    );

    result.fold(
      (failure) => emit(RecentCoursesFailure(message: failure.errorMessage)),
      (recentCourses) {
        this.recentCourses.addAll(recentCourses);

        if (!reset) {
          pageNumber++;
        } else if (recentCourses.length == pageSize) {
          pageNumber = 2;
        }

        hasMore = recentCourses.length == pageSize;
        emit(RecentCoursesSuccess(recentCourses: recentCourses));
      },
    );
  }

  void tryPaginate({required double scroll, required double maxScroll, required int categoryId}) {
    if (recentCourses.isEmpty) return;

    if (scroll >= maxScroll - 200 && hasMore && state is! RecentCoursesPaginationLoading) {
      getRecentCourses(categoryId: categoryId);
    }
  }
}
