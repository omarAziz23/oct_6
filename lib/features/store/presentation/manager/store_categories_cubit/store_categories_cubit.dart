import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'store_categories_state.dart';

class StoreCategoriesCubit extends Cubit<StoreCategoriesState> {
  StoreCategoriesCubit(this.storeRepo) : super(StoreCategoriesInitial());
  final StoreRepo storeRepo;
  int pageNumber = 1;
  final int pageSize = 20;
  bool hasMore = true;
  List<StoreCategoryModel> categories = [];

  Future<void> getStoreCategories() async {
    if (pageNumber == 1) {
      categories.clear();
      emit(StoreCategoriesLoading());
    } else {
      emit(StoreCategoriesPaginationLoading());
    }
    final result = await storeRepo.getStoreCategories(pageNumber: pageNumber, pageSize: pageSize);
    result.fold(
      (failure) => emit(StoreCategoriesFailure(message: failure.errorMessage)),
      (categories) {
        this.categories.addAll(categories);
        pageNumber++;
        hasMore = categories.length == pageSize;
        emit(StoreCategoriesSuccess(categories: categories));
      },
    );
  }

  void tryPaginate({required double scroll, required double maxScroll}) {
    if (categories.isEmpty) return;

    if (scroll >= maxScroll - 200 && hasMore && state is! StoreCategoriesPaginationLoading && state is! StoreCategoriesLoading) {
      getStoreCategories();
    }
  }
}
