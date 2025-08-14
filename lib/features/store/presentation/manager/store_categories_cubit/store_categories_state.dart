part of 'store_categories_cubit.dart';

@immutable
sealed class StoreCategoriesState {}

final class StoreCategoriesInitial extends StoreCategoriesState {}

final class StoreCategoriesLoading extends StoreCategoriesState {}

final class StoreCategoriesPaginationLoading extends StoreCategoriesState {}

final class StoreCategoriesSuccess extends StoreCategoriesState {
  final List<StoreCategoryModel> categories;

  StoreCategoriesSuccess({required this.categories});
}

final class StoreCategoriesFailure extends StoreCategoriesState {
  final String message;

  StoreCategoriesFailure({required this.message});
}
