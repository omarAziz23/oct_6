import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/features/about/data/models/academy_branch.dart';
import 'package:october_6/features/about/data/models/academy_image.dart';
import 'package:october_6/features/about/data/models/partner_model.dart';
import 'package:october_6/features/about/data/repo/about_repo.dart';

class AboutRepoImpl implements AboutRepo {
  final ApiService apiService;

  AboutRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, List<Partner>>> getPartners() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getPartners,
      );
      final List<Partner> partners = Partner.fromJsonList(
        response['data'],
      );
      return Right(partners);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<AcademyBranchModel>>> getAcademyBranch() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getAcademyBranches,
      );
      final List<AcademyBranchModel> branches = AcademyBranchModel.fromJsonList(
        response['data'],
      );
      return Right(branches);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<AcademyImage>>> getAcademyImage({required String imageType}) async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getAcademyImages(imageType: imageType),
      );
      final List<AcademyImage> images = AcademyImage.fromJsonList(
        response['data'],
      );
      return Right(images);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
