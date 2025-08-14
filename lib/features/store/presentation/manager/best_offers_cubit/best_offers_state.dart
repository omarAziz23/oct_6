part of 'best_offers_cubit.dart';

@immutable
sealed class BestOffersState {}

final class BestOffersInitial extends BestOffersState {}

final class BestOffersLoading extends BestOffersState {}

final class BestOffersPaginationLoading extends BestOffersState {}

final class BestOffersSuccess extends BestOffersState {
  final List<BestOfferModel> bestOffers;

  BestOffersSuccess({required this.bestOffers});
}

final class BestOffersFailure extends BestOffersState {
  final String message;

  BestOffersFailure({required this.message});
}
