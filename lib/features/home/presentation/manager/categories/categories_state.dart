part of 'categories_cubit.dart';

@immutable
sealed class CategoriesState {}

final class CategoriesInitial extends CategoriesState {}

final class CategoriesLoading extends CategoriesState {}

final class CategoriesSuccess extends CategoriesState {
  final List<CourseCategoryModel> categories;

  CategoriesSuccess({required this.categories});
}

final class CategoriesFailure extends CategoriesState {
  final String errorMessage;

  CategoriesFailure({required this.errorMessage});
}

final class GuestCategoryLoading extends CategoriesState {}

final class GuestCategorySuccess extends CategoriesState {
  final GuestCategory category;

  GuestCategorySuccess({required this.category});
}

final class GuestCategoryFailure extends CategoriesState {
  final String errorMessage;

  GuestCategoryFailure({required this.errorMessage});
}
