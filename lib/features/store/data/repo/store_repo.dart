import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/store/data/models/best_offer_model.dart';
import 'package:october_6/features/store/data/models/course_details_model.dart';
import 'package:october_6/features/store/data/models/filters/filter_course_model.dart';
import 'package:october_6/features/store/data/models/filters/filter_result_request.dart';
import 'package:october_6/features/store/data/models/filters/filters_data.dart';
import 'package:october_6/features/store/data/models/offer_model.dart';
import 'package:october_6/features/store/data/models/payment_and_branch_model.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_course_model.dart';
import 'package:october_6/features/store/data/models/recent_courses/recent_courses_request.dart' show RecentCoursesRequest;
import 'package:october_6/features/store/data/models/school_supply_model.dart';
import 'package:october_6/features/store/data/models/store_category_model.dart';
import 'package:october_6/features/store/data/models/store_order_request.dart';

abstract class StoreRepo {
  Future<Either<Failure, List<OfferModel>>> getOffers();

  Future<Either<Failure, List<StoreCategoryModel>>> getStoreCategories({required int pageNumber, required int pageSize});

  Future<Either<Failure, List<BestOfferModel>>> getStoreBestOffers({required int pageNumber, required int pageSize});

  Future<Either<Failure, List<SchoolSupplyModel>>> getStoreProducts({required int pageNumber, required int pageSize});

  Future<Either<Failure, FiltersData>> getStoreFilters();

  Future<Either<Failure, CourseDetailsModel>> getCourseDetails({required int id});

  Future<Either<Failure, List<RecentCourseModel>>> getRecentCourses({required RecentCoursesRequest request});

  Future<Either<Failure, PaymentAndBranchModel>> getPaymentMethods();

  Future<Either<Failure, List<FilterCourseModel>>> getFiltersCourses({required FilterResultRequest request});

  Future<Either<Failure, void>> registerStoreOrder({required StoreOrderRequest request});
}
