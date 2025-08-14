part of 'user_category_cubit.dart';

@immutable
sealed class UserCategoryState {}

final class UserCategoryInitial extends UserCategoryState {}
final class UserCategoryLoading extends UserCategoryState {}

final class UserCategorySuccess extends UserCategoryState {
  final UserCategoryModel userCategory;

  UserCategorySuccess({required this.userCategory});
}

final class UserCategoryFailure extends UserCategoryState {
  final String errorMessage;

  UserCategoryFailure({required this.errorMessage});
}