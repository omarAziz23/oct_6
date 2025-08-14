part of 'school_supplies_cubit.dart';

@immutable
sealed class SchoolSuppliesState {}

final class SchoolSuppliesInitial extends SchoolSuppliesState {}

final class SchoolSuppliesLoading extends SchoolSuppliesState {}

final class SchoolSuppliesPaginationLoading extends SchoolSuppliesState {}

final class SchoolSuppliesSuccess extends SchoolSuppliesState {
  final List<SchoolSupplyModel> schoolSupplies;

  SchoolSuppliesSuccess({required this.schoolSupplies});
}

final class SchoolSuppliesFailure extends SchoolSuppliesState {
  final String message;

  SchoolSuppliesFailure({required this.message});
}
