import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';

abstract class AcademyImagesRepo {
  Future<Either<Failure, String>> downloadFile({required String fileId, required Function(int, int)? onProgress});
}