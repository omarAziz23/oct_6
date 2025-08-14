import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/my_courses/data/model/drop_down_data_model.dart';
import 'package:october_6/features/my_courses/data/model/enrollment_course_model.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_model.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_request.dart';
import 'package:october_6/features/my_courses/data/model/register_new_client/register_new_client_request.dart';

abstract class MyCoursesRepo {
  Future<Either<Failure, DropDownDataModel>> getDropDownData();

  Future<Either<Failure, void>> registerNewClient({required RegisterNewClientRequest registerNewClientRequest});

  Future<Either<Failure, List<EnrollmentCourseModel>>> getEnrollCourses({required int pageNumber, required int pageSize});

  Future<Either<Failure, List<PendingPaymentModel>>> getPendingPayment({required PendingPaymentRequestModel request});

  Future<Either<Failure, List<OnlineCourseModel>>> getOnlineCourses({required int pageNumber, required int pageSize});

  Future<Either<Failure, String>> updateIsFavorite({required int courseId});
}
