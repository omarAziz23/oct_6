part of 'requests_cubit.dart';

@immutable
sealed class RequestsState {}

final class RequestsInitial extends RequestsState {}

final class ChangeSelectedRequestReason extends RequestsState {
  final bool isOtherReasonSelected;

  ChangeSelectedRequestReason({required this.isOtherReasonSelected});
}

final class ProofPicked extends RequestsState {}

final class TransferOptionChanged extends RequestsState {}

final class SelectSection extends RequestsState {}

final class SelectBranch extends RequestsState {}

final class RequestReasonLoading extends RequestsState {}

final class RequestReasonSuccess extends RequestsState {
  final List<RequestReasonModel> requestReasons;

  RequestReasonSuccess(this.requestReasons);
}

final class RequestReasonFailure extends RequestsState {
  final String errorMessage;

  RequestReasonFailure(this.errorMessage);
}

final class StudentInformationLoading extends RequestsState {}

final class StudentInformationSuccess extends RequestsState {
  final StudentInformationModel studentInformation;

  StudentInformationSuccess(this.studentInformation);
}

final class StudentInformationFailure extends RequestsState {
  final String errorMessage;

  StudentInformationFailure(this.errorMessage);
}

final class SendRequestLoading extends RequestsState {}

final class SendRequestSuccess extends RequestsState {
  final CreateRequestResponse createRequestResponse;

  SendRequestSuccess(this.createRequestResponse);
}

final class SendRequestFailure extends RequestsState {
  final String errorMessage;

  SendRequestFailure(this.errorMessage);
}

final class SectionsLoading extends RequestsState {}

final class SectionsSuccess extends RequestsState {
  final List<SectionsModel> sections;

  SectionsSuccess(this.sections);
}

final class SectionsFailure extends RequestsState {
  final String errorMessage;

  SectionsFailure(this.errorMessage);
}

final class UnionCardsLoading extends RequestsState {}

final class UnionCardsSuccess extends RequestsState {
  final List<UnionCardModel> unionCards;

  UnionCardsSuccess(this.unionCards);
}

final class UnionCardsFailure extends RequestsState {
  final String errorMessage;

  UnionCardsFailure(this.errorMessage);
}

final class UnionCardsSelected extends RequestsState {}

final class FilePickedUpdated extends RequestsState {}

final class PaymentSystemsLoading extends RequestsState {}

final class PaymentSystemsSuccess extends RequestsState {
  final List<PaymentSystemModel> paymentSystems;

  PaymentSystemsSuccess(this.paymentSystems);
}

final class PaymentSystemsFailure extends RequestsState {
  final String errorMessage;

  PaymentSystemsFailure(this.errorMessage);
}

final class PaymentSystemsSelected extends RequestsState {}

final class ComplaintSelected extends RequestsState {}

final class BranchesLoading extends RequestsState {}

final class BranchesSuccess extends RequestsState {
  final List<BranchModel> branches;

  BranchesSuccess(this.branches);
}

final class BranchesFailure extends RequestsState {
  final String errorMessage;

  BranchesFailure(this.errorMessage);
}

final class StudentRequestLoading extends RequestsState {}

final class StudentRequestSuccess extends RequestsState {
  final List<RequestCategoryModel> categories;

  StudentRequestSuccess(this.categories);
}

final class StudentRequestFailure extends RequestsState {
  final String errorMessage;

  StudentRequestFailure(this.errorMessage);
}
