part of 'download_cubit.dart';

@immutable
sealed class DownloadState {}

final class DownloadInitial extends DownloadState {}

class DownloadInProgress extends DownloadState {
  final double progress;

  DownloadInProgress({required this.progress});
}

class DownloadSuccess extends DownloadState {
  final String path;

  DownloadSuccess({required this.path});
}

class DownloadFailure extends DownloadState {
  final String error;

  DownloadFailure({required this.error});
}
