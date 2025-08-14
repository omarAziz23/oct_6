import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/academy_images/data/repo/academy_images_repo.dart';

part 'academy_images_state.dart';

class AcademyImagesCubit extends Cubit<AcademyImagesState> {
  AcademyImagesCubit(this.repo) : super(AcademyImagesInitial());

  final AcademyImagesRepo repo;
  final CarouselSliderController carouselController = CarouselSliderController();
  final List<String> images = [];
  int selectedIndex = 0;

  final Map<String, double> _progressMap = {};
  final Map<String, String> _fileMap = {};
  final Map<String, String> _errorMap = {};

  void setImages(List<String> newImages) {
    images
      ..clear()
      ..addAll(newImages);
    emit(AcademyImagesInitial());
  }

  void setSelectedIndex(int index) => selectedIndex = index;

  void selectedImage(int index) {
    selectedIndex = index;
    emit(SelectedImageChanged(index));
  }

  void animateCarouselImage(int index) {
    if (selectedIndex != index) {
      selectedIndex = index;
      emit(SelectedImageChanged(index));
      carouselController.jumpToPage(index);
    }
  }

  Future<void> downloadImage(String url) async {
    _progressMap[url] = 0;
    emit(DownloadStatusChanged());

    final response = await repo.downloadFile(
      fileId: url,
      onProgress: (received, total) {
        if (total != -1) {
          _progressMap[url] = received / total;
          emit(DownloadStatusChanged());
        }
      },
    );

    response.fold(
      (failure) {
        _errorMap[url] = failure.errorMessage;
        emit(DownloadStatusChanged());
      },
      (filePath) {
        _fileMap[url] = filePath;
        emit(DownloadStatusChanged());
      },
    );
  }

  double? getProgress(String url) => _progressMap[url];

  String? getFilePath(String url) => _fileMap[url];

  String? getError(String url) => _errorMap[url];
}
