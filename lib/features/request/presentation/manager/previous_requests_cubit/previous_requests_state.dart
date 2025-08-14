part of 'previous_requests_cubit.dart';

@immutable
sealed class PreviousRequestsState {}

final class PreviousRequestsInitial extends PreviousRequestsState {}

final class ChangeRequestsTabIndex extends PreviousRequestsState {}

final class StudentRequestLoading extends PreviousRequestsState {}

final class StudentRequestSuccess extends PreviousRequestsState {
  final StudentRequestsResponse studentRequestsResponse;

  StudentRequestSuccess(this.studentRequestsResponse);
}

final class StudentRequestPaginationLoading extends PreviousRequestsState {
  final StudentRequestsResponse studentRequestsResponse;

  StudentRequestPaginationLoading(this.studentRequestsResponse);
}

final class StudentRequestFailure extends PreviousRequestsState {
  final String errorMessage;

  StudentRequestFailure(this.errorMessage);
}
