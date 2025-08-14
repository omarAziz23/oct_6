import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:october_6/core/networking/api_endpoints.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/networking/api_services.dart';
import 'package:october_6/core/networking/dio_factory.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/login/data/model/login/login_request.dart';
import 'package:october_6/features/login/data/model/login/login_response.dart';

import 'auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiService apiService;

  AuthRepoImpl({required this.apiService});

  @override
  Future<Either<Failure, LoginResponse>> login({required LoginRequest request}) async {
    try {
      final response = await apiService.post(
        endpoint: ApiEndpoints.login,
        data: request.toJson(),
      );
      final LoginResponse loginResponse = LoginResponse.formJson(response['data']);
      // Ensure to add token to headers after success login
      Future.wait(
        [
          SharedPrefHelper.setData(
            key: SharedPrefKeys.token,
            value: loginResponse.token,
          ),
          SharedPrefHelper.setData(
            key: SharedPrefKeys.personalImage,
            value: loginResponse.personalImage,
          ),
          SharedPrefHelper.setData(
            key: SharedPrefKeys.name,
            value: loginResponse.name,
          ),
          SharedPrefHelper.setData(
            key: SharedPrefKeys.code,
            value: loginResponse.code,
          ),
          SharedPrefHelper.setData(
            key: SharedPrefKeys.email,
            value: loginResponse.email,
          ),
          SharedPrefHelper.setData(
            key: SharedPrefKeys.userId,
            value: loginResponse.id,
          ),
          SharedPrefHelper.setData(
            key: SharedPrefKeys.category,
            value: loginResponse.category,
          ),
          SharedPrefHelper.setData(
            value: true,
            key: SharedPrefKeys.firstLaunch,
          ),
        ],
      );

      DioFactory.updateAuthToken(loginResponse.token);
      return Right(loginResponse);
    } catch (e) {
      if (e is DioException) {
        return Left(ServerFailure.fromDioException(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
