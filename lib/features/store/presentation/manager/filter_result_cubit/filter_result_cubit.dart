import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/filters/filter_course_model.dart';
import 'package:october_6/features/store/data/models/filters/filter_options.dart';
import 'package:october_6/features/store/data/models/filters/filter_result_request.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'filter_result_state.dart';

class FilterResultCubit extends Cubit<FilterResultState> {
  FilterResultCubit(this.storeRepo) : super(FilterResultInitial());
  final StoreRepo storeRepo;
  late final FilterOptions filterOptions;
  int pageNumber = 1;
  final int pageSize = 20;
  bool hasMore = true;
  final List<FilterCourseModel> filteredCourses = [];

  void setFilterOptionsAndGetFilterCourses(FilterOptions options) {
    filterOptions = options;
    getFilteredCourses();
  }

  Future<void> getFilteredCourses() async {
    if (pageNumber == 1) {
      filteredCourses.clear();
      emit(FilterCoursesLoading());
    } else {
      emit(FilterCoursesPaginationLoading());
    }

    final options = FilterResultRequest(
      pageNumber: pageNumber,
      pageSize: pageSize,
      categoryId: filterOptions.categoryId,
      offerId: filterOptions.offerId,
      review: filterOptions.review,
      priceMin: filterOptions.priceMin,
      priceMax: filterOptions.priceMax,
    );

    final result = await storeRepo.getFiltersCourses(request: options);

    result.fold(
      (failure) => emit(FilterCoursesFailure(message: failure.errorMessage)),
      (newCourses) {
        filteredCourses.addAll(newCourses);
        pageNumber++;
        hasMore = newCourses.length == pageSize;
        emit(FilterCoursesSuccess(filteredCourses: filteredCourses));
      },
    );
  }

  void tryPaginate({required double scroll, required double maxScroll}) {
    if (filteredCourses.isEmpty) return;

    if (scroll >= maxScroll - 200 && hasMore && state is! FilterCoursesPaginationLoading) {
      getFilteredCourses();
    }
  }
}
