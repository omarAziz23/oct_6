import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/request/data/models/branch_model.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_model.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_response.dart';
import 'package:october_6/features/request/data/models/payment_system_model.dart';
import 'package:october_6/features/request/data/models/request_category.dart';
import 'package:october_6/features/request/data/models/request_reason_model.dart';
import 'package:october_6/features/request/data/models/sections_model.dart';
import 'package:october_6/features/request/data/models/student_information_model.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/data/models/union_card_model.dart';

abstract class RequestsRepo {
  Future<Either<Failure, StudentRequestsResponse>> getStudentRequests({required StudentRequest request, required int page});

  Future<Either<Failure, List<RequestReasonModel>>> getRequestReason({required String type});

  Future<Either<Failure, StudentInformationModel>> getStudentInformation({required String studentCode});

  Future<Either<Failure, CreateRequestResponse>> createStudentRequest({required CreateRequestModel request});

  Future<Either<Failure, String>> downloadFile({required String fileId, required Function(int, int)? onProgress});

  Future<Either<Failure, List<SectionsModel>>> getSections({required String studentCode});

  Future<Either<Failure, List<BranchModel>>> getBranches({required String studentCode});

  Future<Either<Failure, List<UnionCardModel>>> getUnionCards({required String studentCode});

  Future<Either<Failure, List<PaymentSystemModel>>> getPaymentSystems({required String studentCode});

  Future<Either<Failure, List<RequestCategoryModel>>> getStudentCategory({required String studentCode});
}
