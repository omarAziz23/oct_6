import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/category_terms/data/models/check_enrollment_course_model.dart';
import 'package:october_6/features/category_terms/data/repo/category_term_repo.dart';

part 'check_enrollment_state.dart';

class CheckEnrollmentCubit extends Cubit<CheckEnrollmentState> {
  CheckEnrollmentCubit(this.categoryTermsRepo) : super(CheckEnrollmentInitial());
  final CategoryTermRepo categoryTermsRepo;
  late final bool isCourseEnroll;

  Future<void> checkCourseEnroll({required String courseId}) async {
    emit(CheckCourseEnrollLoading());
    final response = await categoryTermsRepo.checkCourseEnroll(courseId: courseId);
    response.fold(
      (failure) {
        emit(CheckCourseEnrollFailure(errorMessage: failure.errorMessage));
      },
      (enrollment) {
        isCourseEnroll = enrollment.data;
        emit(CheckCourseEnrollSuccess(enrollment: enrollment));
      },
    );
  }
}
