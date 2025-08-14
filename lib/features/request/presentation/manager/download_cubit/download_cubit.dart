import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/request/data/repo/requests_repo.dart';

part 'download_state.dart';

class DownloadCubit extends Cubit<DownloadState> {
  DownloadCubit(this.requestsRepo) : super(DownloadInitial());
  final RequestsRepo requestsRepo;

  String getFileName(String fileId) {
    final Uri uri = Uri.parse(fileId);
    final String fileName = uri.pathSegments.last;
    return fileName;
  }

  Future<void> startDownload(String fileId) async {
    emit(DownloadInProgress(progress: 0));

    final response = await requestsRepo.downloadFile(
      fileId: fileId,
      onProgress: (received, total) {
        if (total != -1) {
          final progress = received / total;
          emit(DownloadInProgress(progress: progress));
        }
      },
    );
    response.fold(
      (failure) => emit(DownloadFailure(error: failure.errorMessage)),
      (filePath) => emit(DownloadSuccess(path: filePath)),
    );
  }
}
