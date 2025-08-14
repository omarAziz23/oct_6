import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/login/data/model/login/login_request.dart';
import 'package:october_6/features/login/data/model/login/login_response.dart';

abstract class AuthRepo {
  Future<Either<Failure,LoginResponse>> login({required LoginRequest request});
}