import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/helpers/file_downloader.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/academy_images/data/repo/academy_images_repo.dart';

class AcademyImagesRepoImpl implements AcademyImagesRepo {

  @override
  Future<Either<Failure, String>> downloadFile({required String fileId, required Function(int, int)? onProgress}) async {
    final Uri uri = Uri.parse(fileId);
    final String fileName = uri.pathSegments.last;
    try {
      final String filePath = await FileDownloader.downloadFile(
        url: fileId,
        fileName: fileName,
        onProgress: onProgress,
      );
      return Right(filePath);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
