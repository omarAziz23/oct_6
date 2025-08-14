import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/courses/data/models/user_category_model.dart';
import 'package:october_6/features/courses/data/repo/courses_repo.dart';

part 'user_category_state.dart';

class UserCategoryCubit extends Cubit<UserCategoryState> {
  UserCategoryCubit(this.coursesRepo) : super(UserCategoryInitial());
  final CoursesRepo coursesRepo;

  Future<void> getCategoryForUser({required String id}) async {
    emit(UserCategoryLoading());
    final result = await coursesRepo.getCategoryForUser(id: id);
    result.fold(
          (failure) {
        emit(
          UserCategoryFailure(
            errorMessage: failure.errorMessage,
          ),
        );
      },
          (userCategory) {
        emit(
          UserCategorySuccess(
            userCategory: userCategory,
          ),
        );
      },
    );
  }
}
