import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request.dart';
import 'package:october_6/features/request/data/models/student_requests/student_request_model.dart';
import 'package:october_6/features/request/data/repo/requests_repo.dart';

part 'previous_requests_state.dart';

class PreviousRequestsCubit extends Cubit<PreviousRequestsState> {
  PreviousRequestsCubit(this.requestsRepo) : super(PreviousRequestsInitial());
  final RequestsRepo requestsRepo;
  int selectedRequestsTabIndex = 0;
  //final String studentCode = '1215888';
  final String studentCode = SharedPrefHelper.getString(key: SharedPrefKeys.code);
  String selectedRequestStatus = 'all';

  void changeRequestsTabIndex(int index, String status) {
    selectedRequestsTabIndex = index;
    selectedRequestStatus = status;
    emit(ChangeRequestsTabIndex());
  }

  Future<void> getStudentRequests({required StudentRequest request, required int page}) async {
    emit(StudentRequestLoading());
    final response = await requestsRepo.getStudentRequests(request: request, page: page);
    response.fold(
      (failure) {
        emit(StudentRequestFailure(failure.errorMessage));
      },
      (studentRequests) {
        emit(StudentRequestSuccess(studentRequests));
      },
    );
  }

  Future<void> getMoreRequests({required StudentRequest request, required int page}) async {
    if (state is StudentRequestSuccess) {
      final StudentRequestSuccess currentState = state as StudentRequestSuccess;
      emit(StudentRequestPaginationLoading(currentState.studentRequestsResponse));

      final response = await requestsRepo.getStudentRequests(request: request, page: page);

      response.fold(
        (failure) => emit(StudentRequestFailure(failure.errorMessage)),
        (newResponse) {
          final List<StudentRequestModel> combinedRequests = List<StudentRequestModel>.from(currentState.studentRequestsResponse.studentRequests)..addAll(newResponse.studentRequests);

          final StudentRequestsResponse updatedResponse = StudentRequestsResponse(
            studentRequests: combinedRequests,
            hasPagination: newResponse.hasPagination,
            total: newResponse.total,
            perPage: newResponse.perPage,
            currentPage: newResponse.currentPage,
            nextPageUrl: newResponse.nextPageUrl,
            previousPageUrl: newResponse.previousPageUrl,
          );

          emit(StudentRequestSuccess(updatedResponse));
        },
      );
    }
  }
}
