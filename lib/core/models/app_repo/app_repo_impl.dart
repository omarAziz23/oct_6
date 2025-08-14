import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/models/app_models/academy_contacts.dart';
import 'package:october_6/core/models/app_repo/app_repo.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';

class AppRepoImpl extends AppRepo {
  AppRepoImpl({required this.apiService});

  final ApiService apiService;

  @override
  Future<Either<Failure, AcademyContact>> getAcademyContacts() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getAcademyContacts,
      );
      final AcademyContact academyContact = AcademyContact.fromJson(response['data'][0]);
      return Right(academyContact);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, int>> getNotificationCount() async {
    try {
      final response = await apiService.get(
        endpoint: ApiEndpoints.getLectureNotificationCount,
      );
      final data = response['data'];
      if (data == null) {
        return const Left(
          ServerFailure(
            'data key is null',
          ),
        );
      }
      final int notificationCount = data;
      return Right(notificationCount);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
