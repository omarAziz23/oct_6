part of 'filters_cubit.dart';

@immutable
sealed class FiltersState {}

final class FiltersInitial extends FiltersState {}

final class FiltersLoading extends FiltersState {}

final class FiltersSuccess extends FiltersState {
  final FiltersData filters;

  FiltersSuccess({required this.filters});
}

final class FiltersFailure extends FiltersState {
  final String message;

  FiltersFailure({required this.message});
}

final class FilterTabUpdated extends FiltersState {}

final class RatingTabUpdated extends FiltersState {}

final class PriceRangeUpdated extends FiltersState {}

final class MainSectionUpdated extends FiltersState {}

final class SubSectionUpdated extends FiltersState {}

