import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';
import 'package:october_6/features/home/data/repos/home_repo.dart';

part 'academy_videos_state.dart';

class AcademyVideosCubit extends Cubit<AcademyVideosState> {
  AcademyVideosCubit(this.homeRepo) : super(AcademyVideosInitial());
  final HomeRepo homeRepo;

  Future<void> getAcademyVideos({required int videoType}) async {
    emit(AcademyVideosLoading());
    final Either<Failure, List<AcademyVideoModel>> response = await homeRepo.getAcademyVideos(videoType: videoType);
    response.fold(
      (failure) => emit(AcademyVideosFailure(errorMessage: failure.errorMessage)),
      (videos) => emit(AcademyVideosSuccess(academyVideos: videos)),
    );
  }
}
