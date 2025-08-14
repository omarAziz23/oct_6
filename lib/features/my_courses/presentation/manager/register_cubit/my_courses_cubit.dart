import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/features/my_courses/data/model/drop_down_data_model.dart';
import 'package:october_6/features/my_courses/data/model/enrollment_course_model.dart';
import 'package:october_6/features/my_courses/data/model/online_courses_model.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_model.dart';
import 'package:october_6/features/my_courses/data/model/pending_payment/pending_payment_request.dart';
import 'package:october_6/features/my_courses/data/model/register_new_client/register_new_client_request.dart';
import 'package:october_6/features/my_courses/data/repo/my_courses_repo.dart';

part 'my_courses_state.dart';

class MyCoursesCubit extends Cubit<MyCoursesState> {
  MyCoursesCubit(this.registerRepo) : super(RegisterInitial());
  final MyCoursesRepo registerRepo;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  late int acquaintanceId;
  late int govId;
  late int qualificationId;
  late int branchId;
  late int sectionId;
  late String graduationYear;

  Future<void> getDropDownData() async {
    emit(DropDownDataLoading());
    final result = await registerRepo.getDropDownData();
    result.fold(
      (failure) => emit(DropDownDataFailure(errorMessage: failure.errorMessage)),
      (success) => emit(DropDownDataSuccess(dropDownDataModel: success)),
    );
  }

  Future<void> registerNewClient({required RegisterNewClientRequest registerNewClientRequest}) async {
    emit(RegisterLoading());
    final result = await registerRepo.registerNewClient(registerNewClientRequest: registerNewClientRequest);
    result.fold(
      (failure) => emit(RegisterFailure(errorMessage: failure.errorMessage)),
      (success) => emit(RegisterSuccess()),
    );
  }

  // ===================== Enrollment Courses ======================
  int enrollmentPageNumber = 1;
  int enrollmentPageSize = 10;
  final List<EnrollmentCourseModel> enrollmentList = [];
  bool hasMoreEnrollment = true;

  void resetEnrollment() {
    enrollmentPageNumber = 1;
    enrollmentPageSize = 10;
    enrollmentList.clear();
    hasMoreEnrollment = true;
  }

  Future<void> getEnrollmentCourses() async {
    if (enrollmentPageNumber == 1) {
      enrollmentList.clear();
      emit(EnrollmentCoursesLoading());
    } else {
      emit(EnrollmentCoursesPaginationLoading());
    }
    final result = await registerRepo.getEnrollCourses(
      pageNumber: enrollmentPageNumber,
      pageSize: enrollmentPageSize,
    );
    result.fold(
      (failure) => emit(EnrollmentCoursesFailure(errorMessage: failure.errorMessage)),
      (courses) {
        enrollmentList.addAll(courses);
        enrollmentPageNumber++;
        hasMoreEnrollment = courses.length == enrollmentPageSize;
        emit(EnrollmentCoursesSuccess());
      },
    );
  }

  void tryPaginateEnrollmentCourses({required double scroll, required double maxScroll}) {
    if (enrollmentList.isEmpty) return;

    if (scroll >= maxScroll - 200 && hasMoreEnrollment && state is! EnrollmentCoursesPaginationLoading) {
      getEnrollmentCourses();
    }
  }

  // ===================== Online Courses ======================
  int onlineCoursesPageNumber = 1;
  int onlineCoursesPageSize = 10;
  final List<OnlineCourseModel> onlineCoursesList = [];
  bool hasMoreOnlineCourses = true;

  void resetOnlineCourses() {
    onlineCoursesPageNumber = 1;
    onlineCoursesPageSize = 10;
    onlineCoursesList.clear();
    hasMoreOnlineCourses = true;
  }

  Future<void> getOnlineCourses() async {
    if (onlineCoursesPageNumber == 1) {
      onlineCoursesList.clear();
      emit(OnlineCoursesLoading());
    } else {
      emit(OnlineCoursesPaginationLoading());
    }
    final result = await registerRepo.getOnlineCourses(
      pageNumber: onlineCoursesPageNumber,
      pageSize: onlineCoursesPageSize,
    );
    result.fold(
      (failure) => emit(OnlineCoursesFailure(errorMessage: failure.errorMessage)),
      (courses) {
        onlineCoursesList.addAll(courses);
        onlineCoursesPageNumber++;
        hasMoreOnlineCourses = courses.length == onlineCoursesPageSize;
        emit(OnlineCoursesSuccess());
      },
    );
  }

  void tryPaginateOnlineCourses({required double scroll, required double maxScroll}) {
    if (scroll >= maxScroll - 200 && hasMoreOnlineCourses && state is! OnlineCoursesPaginationLoading) {
      getOnlineCourses();
    }
  }

  Future<void> updateIsFavorite({required int courseId, required int index}) async {
    emit(UpdateIsFavoriteLoading(index));
    final response = await registerRepo.updateIsFavorite(courseId: courseId);
    response.fold(
      (failure) {
        emit(UpdateIsFavoriteFailure(errorMessage: failure.errorMessage, index: index));
      },
      (successMessage) {
        final current = onlineCoursesList[index];
        onlineCoursesList[index] = current.copyWith(
          isFavorite: !(current.isFavorite),
        );
        emit(UpdateIsFavoriteSuccess(
          successMessage: successMessage,
          index: index,
        ));
        emit(OnlineCoursesSuccess());
      },
    );
  }

  // ===================== Pending Payment ======================
  int pendingPaymentPageNumber = 1;
  int pendingPaymentPageSize = 10;
  final List<PendingPaymentModel> pendingPaymentList = [];
  bool hasMorePendingPayment = true;

  void resetPendingPayment() {
    pendingPaymentPageNumber = 1;
    pendingPaymentPageSize = 10;
    pendingPaymentList.clear();
    hasMorePendingPayment = true;
  }

  Future<void> getPendingPayments() async {
    if (pendingPaymentPageNumber == 1) {
      pendingPaymentList.clear();
      emit(PendingPaymentsLoading());
    } else {
      emit(PendingPaymentsPaginationLoading());
    }
    final result = await registerRepo.getPendingPayment(
      request: PendingPaymentRequestModel(
        pageNumber: pendingPaymentPageNumber,
        pageSize: pendingPaymentPageSize,
      ),
    );
    result.fold(
      (failure) => emit(PendingPaymentsFailure(errorMessage: failure.errorMessage)),
      (pendingPayments) {
        pendingPaymentList.addAll(pendingPayments);
        pendingPaymentPageNumber++;
        hasMorePendingPayment = pendingPayments.length == pendingPaymentPageSize;
        emit(PendingPaymentsSuccess());
      },
    );
  }

  void tryPaginatePendingPayments({required double scroll, required double maxScroll}) {
    if (pendingPaymentList.isEmpty) return;

    if (scroll >= maxScroll - 200 && hasMorePendingPayment && state is! PendingPaymentsPaginationLoading) {
      getPendingPayments();
    }
  }

  @override
  Future<void> close() {
    nameController.dispose();
    nationalIdController.dispose();
    phoneController.dispose();
    return super.close();
  }
}
