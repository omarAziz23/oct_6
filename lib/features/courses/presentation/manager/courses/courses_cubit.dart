import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/features/courses/data/models/semesters.dart';
import 'package:october_6/features/courses/data/repo/courses_repo.dart';

part 'courses_state.dart';

class CoursesCubit extends Cubit<CoursesState> {
  CoursesCubit(this.coursesRepo) : super(CoursesInitial());
  final CoursesRepo coursesRepo;

  Future<void> getCategoriesByType() async {
    emit(CourseCategoryLoading());
    final result = await coursesRepo.getCategoriesByType();
    if (isClosed) return;
    result.fold(
      (failure) => emit(CourseCategoryFailure(
        errorMessage: failure.errorMessage,
      )),
      (categories) => emit(
        CourseCategorySuccess(
          courseCategories: categories,
        ),
      ),
    );
  }

  Future<void> getCategoryForGuest({required String id}) async {
    emit(GuestCategoryLoading());
    final result = await coursesRepo.getCategoryForGuest(id: id);
    if (isClosed) return;
    result.fold(
      (failure) {
        if (isClosed) return;
        emit(
          GuestCategoryFailure(
            errorMessage: failure.errorMessage,
          ),
        );
      },
      (category) {
        if (isClosed) return;
        emit(
          GuestCategorySuccess(
            category: category,
          ),
        );
      },
    );
  }

  Future<void> getSemesters() async {
    emit(SemestersLoading());
    final result = await coursesRepo.getSemesters();
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        SemestersFailure(
          errorMessage: failure.errorMessage,
        ),
      ),
      (semesters) => emit(
        SemestersSuccess(
          semesters: semesters,
        ),
      ),
    );
  }
}
