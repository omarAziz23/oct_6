part of 'academy_videos_cubit.dart';

@immutable
sealed class AcademyVideosState {}

final class AcademyVideosInitial extends AcademyVideosState {}

final class AcademyVideosLoading extends AcademyVideosState {}

final class AcademyVideosSuccess extends AcademyVideosState {
  final List<AcademyVideoModel> academyVideos;

  AcademyVideosSuccess({required this.academyVideos});
}

final class AcademyVideosFailure extends AcademyVideosState {
  final String errorMessage;

  AcademyVideosFailure({required this.errorMessage});
}
