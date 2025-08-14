import 'package:dartz/dartz.dart';
import 'package:october_6/core/networking/api_failure.dart';
import 'package:october_6/features/about/data/models/academy_branch.dart';
import 'package:october_6/features/about/data/models/academy_image.dart';
import 'package:october_6/features/about/data/models/partner_model.dart';

abstract class AboutRepo {
  Future<Either<Failure,List<Partner>>> getPartners();
  Future<Either<Failure,List<AcademyBranchModel>>> getAcademyBranch();
  Future<Either<Failure,List<AcademyImage>>> getAcademyImage({required String imageType});
}