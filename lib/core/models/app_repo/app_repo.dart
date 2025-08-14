import 'package:dartz/dartz.dart';
import 'package:october_6/core/models/app_models/academy_contacts.dart';
import 'package:october_6/core/networking/api_failure.dart';

abstract class AppRepo {
  Future<Either<Failure, AcademyContact>> getAcademyContacts();
  Future<Either<Failure, int>> getNotificationCount();
}
