import 'package:dartz/dartz.dart';
import 'package:october_6/core/models/app_models/course_category_model.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/core/models/app_models/guest_category.dart';
import 'package:october_6/features/courses/data/models/semesters.dart';
import 'package:october_6/features/courses/data/models/user_category_model.dart';

abstract class CoursesRepo {
  Future<Either<Failure, List<CourseCategoryModel>>> getCategoriesByType();

  Future<Either<Failure, GuestCategory>> getCategoryForGuest({required String id});

  Future<Either<Failure, UserCategoryModel>> getCategoryForUser({required String id});

  Future<Either<Failure, List<Semester>>> getSemesters();
}
