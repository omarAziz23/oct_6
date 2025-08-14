import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/home/data/models/review_model.dart';
import 'package:october_6/features/home/data/repos/home_repo.dart';

part 'reviews_state.dart';

class ReviewsCubit extends Cubit<ReviewsState> {
  ReviewsCubit(this.homeRepo) : super(ReviewsInitial());
  final HomeRepo homeRepo;
  List<ReviewsModel> _allFilteredReviews = [];

  Future<void> getReviewsList() async {
    emit(ReviewsLoading());
    final result = await homeRepo.getReviewsList();
    if(isClosed) return;
    result.fold(
      (failure) {
        if(isClosed) return;
        emit(
          ReviewsFailure(
            errorMessage: failure.errorMessage,
          ),
        );
      },
      (reviews) {
        if(isClosed) return;
        _allFilteredReviews = reviews;
        emit(
          ReviewsSuccess(
            reviews: reviews,
          ),
        );
      },
    );
  }

  void filterReviews(int? rating) {
    if (state is ReviewsSuccess) {
      final filteredReviews = rating == null
          ? _allFilteredReviews
          : _allFilteredReviews.where((review) => review.point == rating).toList();

      emit(ReviewsSuccess(reviews: filteredReviews));
    }
  }
}
