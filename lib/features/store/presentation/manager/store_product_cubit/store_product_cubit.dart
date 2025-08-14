import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/course_details_model.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'store_product_state.dart';

class StoreProductCubit extends Cubit<StoreProductState> {
  StoreProductCubit(this.storeRepo) : super(StoreProductInitial());
  final StoreRepo storeRepo;
  int productDetailsTabIndex = 0;
  late final CourseDetailsModel courseDetails;
  late final ProductItemModel product;
  int filterIndex = 0;
  final List<Review> reviews = [];

  void setProduct(ProductItemModel product) {
    this.product = product;
  }

  void changeProductDetailsTab(int index) {
    productDetailsTabIndex = index;
    emit(StoreProductTabChanged());
  }

  Future<void> getCourseDetails() async {
    emit(CourseDetailsLoading());
    final result = await storeRepo.getCourseDetails(id: product.courseId);
    result.fold(
      (failure) => emit(CourseDetailsFailure(message: failure.errorMessage)),
      (courseDetails) {
        this.courseDetails = courseDetails;
        reviews.addAll(courseDetails.reviewsList);
        emit(CourseDetailsSuccess(courseDetails: courseDetails));
      },
    );
  }

  void updateFilterIndex(int index) {
    filterIndex = index;
    emit(FilterIndexUpdated());
  }

  List<Review> get filteredStoreReviews {
    if (filterIndex == 0) return reviews;

    final selectedRating = 6 - filterIndex;
    return reviews.where((review) => review.rate == selectedRating).toList();
  }
}
