import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/store/data/models/offer_model.dart';
import 'package:october_6/features/store/data/repo/store_repo.dart';

part 'offers_state.dart';

class OffersCubit extends Cubit<OffersState> {
  OffersCubit(this.storeRepo) : super(OffersInitial()) {
    pageController = PageController(
      viewportFraction: 0.9,
    );
  }

  final StoreRepo storeRepo;
  late final PageController pageController;

  Future<void> getOffers() async {
    emit(OffersLoading());
    final result = await storeRepo.getOffers();
    result.fold(
      (failure) => emit(OffersFailure(message: failure.errorMessage)),
      (offers) => emit(OffersSuccess(offers: offers)),
    );
  }

  void onDotClicked(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }
}
