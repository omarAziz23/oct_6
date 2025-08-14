part of 'partners_cubit.dart';

@immutable
sealed class PartnersState {}

final class PartnersInitial extends PartnersState {}
final class PartnersLoading extends PartnersState {}
final class PartnersSuccess extends PartnersState {
  final List<Partner> partners;

  PartnersSuccess({required this.partners});
}
final class PartnersFailure extends PartnersState {
  final String errorMessage;
  PartnersFailure({required this.errorMessage});
}
