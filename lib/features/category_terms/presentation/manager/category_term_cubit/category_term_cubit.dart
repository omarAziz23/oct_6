import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_request.dart';
import 'package:october_6/features/category_terms/data/models/category_courses/category_courses_response.dart';
import 'package:october_6/features/category_terms/data/models/coures_model.dart';
import 'package:october_6/features/category_terms/data/models/course_review/course_review_request.dart';
import 'package:october_6/features/category_terms/data/repo/category_term_repo.dart';

part 'category_term_state.dart';

class CategoryTermCubit extends Cubit<CategoryTermState> {
  CategoryTermCubit(this.categoryTermsRepo) : super(CategoryTermsInitial());
  final CategoryTermRepo categoryTermsRepo;
  int detailsTabIndex = 0;
  int filterIndex = 0;
  CourseModel? course;
  final List<Review> reviews = [];
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController reviewController = TextEditingController();
  double userRating = 0;

  void changeDetailsTab(int index) {
    detailsTabIndex = index;
    emit(DetailsTabChanged());
  }

  void updateFilterIndex(int index) {
    filterIndex = index;
    emit(FilterIndexUpdated());
  }

  List<Review> get filteredReviews {
    if (filterIndex == 0) return reviews;

    final selectedRating = 6 - filterIndex;
    return reviews.where((review) => review.rate == selectedRating).toList();
  }

  Future<void> getCoursesByCategorySemesterId({required CategoryCourseRequest categoryCourseRequest}) async {
    emit(CoursesLoading());
    final response = await categoryTermsRepo.getCoursesByCategorySemesterId(categoryCourseRequest: categoryCourseRequest);
    response.fold(
      (failure) {
        emit(CoursesFailure(errorMessage: failure.errorMessage));
      },
      (courses) {
        emit(CoursesSuccess(courses: courses));
      },
    );
  }

  Future<void> getCourseDetails({required String id}) async {
    emit(CategoryCourseLoading());
    final response = await categoryTermsRepo.getCourseById(id: id);
    response.fold(
      (failure) {
        emit(CategoryCourseFailure(errorMessage: failure.errorMessage));
      },
      (course) {
        emit(CategoryCourseSuccess(course: course));
        this.course = course;
        reviews.addAll(course.reviewsList);
      },
    );
  }

  Future<void> registerReview({required CourseReviewRequest reviewRequest}) async {
    emit(RegisterReviewLoading());
    final response = await categoryTermsRepo.registerCourseReview(reviewRequest: reviewRequest);
    response.fold(
      (failure) {
        emit(RegisterReviewFailure(errorMessage: failure.errorMessage));
      },
      (course) {
        userRating = 0;
        reviewController.clear();
        emit(RegisterReviewSuccess());
      },
    );
  }

  Future<void> updateIsFavorite({required int courseId}) async {
    emit(UpdateIsFavoriteLoading());
    final response = await categoryTermsRepo.updateIsFavorite(courseId: courseId);
    response.fold(
      (failure) {
        emit(UpdateIsFavoriteFailure(errorMessage: failure.errorMessage));
      },
      (successMessage) {
        emit(UpdateIsFavoriteSuccess(successMessage: successMessage));
      },
    );
  }

  @override
  Future<void> close() {
    reviewController.dispose();
    return super.close();
  }
}
