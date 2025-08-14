import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/school_supply_model.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'school_supplies_state.dart';

class SchoolSuppliesCubit extends Cubit<SchoolSuppliesState> {
  SchoolSuppliesCubit(this.storeRepo) : super(SchoolSuppliesInitial());
  final StoreRepo storeRepo;
  int pageNumber = 1;
  final int pageSize = 20;
  bool hasMore = true;
  List<SchoolSupplyModel> schoolSupplies = [];

  Future<void> getSchoolSupplies() async {
    if (pageNumber == 1) {
      schoolSupplies.clear();
      emit(SchoolSuppliesLoading());
    } else {
      emit(SchoolSuppliesPaginationLoading());
    }
    final result = await storeRepo.getStoreProducts(pageNumber: pageNumber, pageSize: pageSize);
    result.fold(
      (failure) => emit(SchoolSuppliesFailure(message: failure.errorMessage)),
      (schoolSupplies) {
        this.schoolSupplies.addAll(schoolSupplies);
        pageNumber++;
        hasMore = schoolSupplies.length == pageSize;
        emit(SchoolSuppliesSuccess(schoolSupplies: schoolSupplies));
      },
    );
  }

  void tryPaginate({required double scroll, required double maxScroll}) {
    if (schoolSupplies.isEmpty) return;

    if (scroll >= maxScroll - 200 && hasMore && state is! SchoolSuppliesPaginationLoading) {
      getSchoolSupplies();
    }
  }
}
