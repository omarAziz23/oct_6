import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/about/data/models/academy_image.dart';
import 'package:october_6/features/about/data/repo/about_repo.dart';

part 'about_academy_state.dart';

class AboutAcademyCubit extends Cubit<AboutAcademyState> {
  AboutAcademyCubit(this.aboutRepo) : super(AboutAcademyInitial());
  final AboutRepo aboutRepo;

  Future<void> getAcademyImages({required String imageType}) async {
    emit(AcademyImagesLoading());
    final result = await aboutRepo.getAcademyImage(imageType: imageType);
    if (isClosed) return;
    result.fold(
      (failure) {
        if (isClosed) return;
        emit(AcademyImagesFailure(errorMessage: failure.errorMessage));
      },
      (images) {
        if (isClosed) return;
        emit(AcademyImagesSuccess(images: images));
      },
    );
  }
}
