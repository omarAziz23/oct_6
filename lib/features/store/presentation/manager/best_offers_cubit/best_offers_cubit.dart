import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/best_offer_model.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'best_offers_state.dart';

class BestOffersCubit extends Cubit<BestOffersState> {
  BestOffersCubit(this.storeRepo) : super(BestOffersInitial());
  final StoreRepo storeRepo;
  int pageNumber = 1;
  final int pageSize = 20;
  bool hasMore = true;
  List<BestOfferModel> bestOffers = [];

  Future<void> getBestOffers() async {
    if (pageNumber == 1) {
      bestOffers.clear();
      emit(BestOffersLoading());
    } else {
      emit(BestOffersPaginationLoading());
    }
    final result = await storeRepo.getStoreBestOffers(pageNumber: pageNumber, pageSize: pageSize);
    result.fold(
      (failure) => emit(BestOffersFailure(message: failure.errorMessage)),
      (bestOffers) {
        this.bestOffers.addAll(bestOffers);
        pageNumber++;
        hasMore = bestOffers.length == pageSize;
        emit(BestOffersSuccess(bestOffers: bestOffers));
      },
    );
  }

  void tryPaginate({required double scroll, required double maxScroll}) {
    if (bestOffers.isEmpty) return;

    if (scroll >= maxScroll - 200 && hasMore && state is! BestOffersPaginationLoading) {
      getBestOffers();
    }
  }
}
