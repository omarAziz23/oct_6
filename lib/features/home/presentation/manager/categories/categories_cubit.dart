import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/features/home/data/repos/home_repo.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this.homeRepo) : super(CategoriesInitial());
  final HomeRepo homeRepo;

  Future<void> getCategoriesByType() async {
    emit(CategoriesLoading());
    final result = await homeRepo.getCategoriesByType();
    if(isClosed) return;
    result.fold(
      (failure) {
        if(isClosed) return;
        emit(
          CategoriesFailure(
            errorMessage: failure.errorMessage,
          ),
        );
      },
      (categories) {
        if(isClosed) return;
        emit(
          CategoriesSuccess(
            categories: categories,
          ),
        );
      },
    );
  }

  Future<void> getCategoryForGuest({required String id}) async {
    emit(GuestCategoryLoading());
    final result = await homeRepo.getCategoryForGuest(id: id);
    if(isClosed) return;
    result.fold(
      (failure) {
        if(isClosed) return;
        emit(
          GuestCategoryFailure(
            errorMessage: failure.errorMessage,
          ),
        );
      },
      (category) {
        if(isClosed) return;
        emit(
          GuestCategorySuccess(
            category: category,
          ),
        );
      },
    );
  }
}
