part of 'store_product_cubit.dart';

@immutable
sealed class StoreProductState {}

final class StoreProductInitial extends StoreProductState {}

final class StoreProductTabChanged extends StoreProductState {}

final class CourseDetailsLoading extends StoreProductState {}

final class CourseDetailsSuccess extends StoreProductState {
  final CourseDetailsModel courseDetails;

  CourseDetailsSuccess({required this.courseDetails});
}

final class CourseDetailsFailure extends StoreProductState {
  final String message;

  CourseDetailsFailure({required this.message});
}

final class FilterIndexUpdated extends StoreProductState {}
