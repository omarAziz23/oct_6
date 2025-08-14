import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/data/models/request_category.dart';

enum RequestType {
  normalRequest,
  transferRequest,
  cardRequest,
  switchPaymentSystemRequest,
  complaintsRequest,
}

class RequestArgsModel {
  final StudentRequestCategory? category;
  final StudentRequestModel? studentRequestModel;
  final RequestType requestType;

  const RequestArgsModel({
    this.category,
    this.studentRequestModel,
    required this.requestType,
  });
}
