import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/filters/filter_options.dart';
import 'package:october_6/features/store/data/models/filters/filters_data.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';
import 'package:october_6/features/store/presentation/manager/cart_cubit/cart_cubit.dart';

part 'filters_state.dart';

class FiltersCubit extends Cubit<FiltersState> {
  FiltersCubit(this.storeRepo) : super(FiltersInitial());

  final StoreRepo storeRepo;

  // Selected filter items and states
  late FilterItem selectedFilter;
  late final FiltersData filtersData;
  int? selectedRating;
  int? selectedRatingTabIndex;
  RangeValues selectedPriceRange = const RangeValues(0, 10000);
  FilterItem? selectedMainSection;
  FilterItem? selectedSubSection;
  StoreCategoryModel? selectedCategory;
  bool isMainSectionSelected = false;
  late final CartCubit cartCubit;

  void setCartCubit(CartCubit value) {
    cartCubit = value;
  }

  void setSelectedCategory(StoreCategoryModel? category) {
    selectedCategory = category;
    if (selectedCategory != null) {
      selectedMainSection = FilterItem(
        id: selectedCategory!.id,
        name: selectedCategory!.name,
      );
      isMainSectionSelected = true;
      emit(MainSectionUpdated());
    }
  }

  // Fetch filters from r epo
  Future<void> getFilters() async {
    emit(FiltersLoading());
    final result = await storeRepo.getStoreFilters();

    result.fold(
      (failure) => emit(FiltersFailure(message: failure.errorMessage)),
      (filters) {
        filtersData = filters;
        selectedFilter = filters.category.first;
        emit(FiltersSuccess(filters: filters));
      },
    );
  }

  // Selectors with toggle behavior
  void selectFilter(FilterItem filterItem) {
    selectedFilter = filterItem;
    emit(FilterTabUpdated());
  }

  void selectRating({int? rating, required int index}) {
    if (selectedRating == rating && selectedRatingTabIndex == index) {
      selectedRating = null;
      selectedRatingTabIndex = null;
    } else {
      selectedRating = rating;
      selectedRatingTabIndex = index;
    }
    emit(RatingTabUpdated());
  }

  void updatePriceRange(RangeValues rangeValues) {
    selectedPriceRange = rangeValues;
    emit(PriceRangeUpdated());
  }

  void selectMainSection(FilterItem filterItem) {
    if (selectedMainSection == filterItem) {
      selectedMainSection = null;
    } else {
      selectedMainSection = filterItem;
    }
    emit(MainSectionUpdated());
  }

  void selectSubSection(FilterItem filterItem) {
    if (selectedSubSection == filterItem) {
      selectedSubSection = null;
    } else {
      selectedSubSection = filterItem;
    }
    emit(SubSectionUpdated());
  }

  FilterOptions getFilterOptions() {
    return FilterOptions(
      categoryId: selectedMainSection?.id,
      offerId: selectedSubSection?.id,
      review: selectedRating,
      priceMin: selectedPriceRange.start.toInt(),
      priceMax: selectedPriceRange.end.toInt(),
    );
  }
}
