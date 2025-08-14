import 'package:dartz/dartz.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/home/data/models/academy_videos_model.dart';
import 'package:october_6/features/home/data/models/count_statistics.dart';
import 'package:october_6/features/home/data/models/review_model.dart';

abstract class HomeRepo {
  Future<Either<Failure, CountStatistics>> getCountStatistics();
  Future<Either<Failure, List<CourseCategoryModel>>> getCategoriesByType();
  Future<Either<Failure, GuestCategory>> getCategoryForGuest({required String id});
  Future<Either<Failure, List<AcademyVideoModel>>> getAcademyVideos({required int videoType});
  Future<Either<Failure, List<ReviewsModel>>> getReviewsList();
}
