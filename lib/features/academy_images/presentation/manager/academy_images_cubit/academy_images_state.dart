part of 'academy_images_cubit.dart';

@immutable
sealed class AcademyImagesState {}

final class AcademyImagesInitial extends AcademyImagesState {}

class SelectedImageChanged extends AcademyImagesState {
  final int index;

  SelectedImageChanged(this.index);
}

class DownloadStatusChanged extends AcademyImagesState {}
