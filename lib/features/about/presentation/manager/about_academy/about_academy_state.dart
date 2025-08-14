part of 'about_academy_cubit.dart';

@immutable
sealed class AboutAcademyState {}

final class AboutAcademyInitial extends AboutAcademyState {}
final class AcademyImagesLoading extends AboutAcademyState {}
final class AcademyImagesSuccess extends AboutAcademyState {
  final List<AcademyImage> images;
  AcademyImagesSuccess({required this.images});
}
final class AcademyImagesFailure extends AboutAcademyState {
  final String errorMessage;
  AcademyImagesFailure({required this.errorMessage});
}
