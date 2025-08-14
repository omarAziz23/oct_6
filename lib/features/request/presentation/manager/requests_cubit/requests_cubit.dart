import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:october_6/core/helpers/toast_helper.dart';
import 'package:october_6/core/shared/shared_pref_helper.dart';
import 'package:october_6/core/shared/shared_pref_keys.dart';
import 'package:october_6/features/request/data/models/branch_model.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_model.dart';
import 'package:october_6/features/request/data/models/create_request/create_request_response.dart';
import 'package:october_6/features/request/data/models/payment_system_model.dart';
import 'package:october_6/features/request/data/models/request_category.dart';
import 'package:october_6/features/request/data/models/request_reason_model.dart';
import 'package:october_6/features/request/data/models/sections_model.dart';
import 'package:october_6/features/request/data/models/student_information_model.dart';
import 'package:october_6/features/request/data/models/student_requests/complaint_model.dart';
import 'package:october_6/features/request/data/models/transfer_option.dart';
import 'package:october_6/features/request/data/models/union_card_model.dart';
import 'package:october_6/features/request/data/repo/requests_repo.dart';

part 'requests_state.dart';

enum CardPhotoType {
  nationalIdFront,
  nationalIdBack,
  pictureId,
  secondaryQualification,
  graduationCertificate,
}

class RequestsCubit extends Cubit<RequestsState> {
  RequestsCubit(this.requestsRepo) : super(RequestsInitial());
  final RequestsRepo requestsRepo;

  // State and selections
  StudentRequestCategory? category;
  File? selectedProof;
  RequestReasonModel? selectedRequestReason;
  TransferOption? selectedTransferOption;
  SectionsModel? selectedSection;
  BranchModel? selectedBranch;
  UnionCardModel? selectedUnionCard;
  PaymentSystemModel? selectedPaymentSystem;
  ComplaintModel? selectedComplaint;

  // Data holders
  //final String studentCode = '1215888';

  final String studentCode = SharedPrefHelper.getString(key: SharedPrefKeys.code);

  final List<TransferOption> transferOptions = [
    TransferOption(id: 1, name: 'التحويل الي قسم اخر'),
    TransferOption(id: 2, name: 'التحويل الي فرع اخر'),
  ];

  final List<String> cardTitles = [
    'ارفق صورة البطاقة الأمامية',
    'ارفق صورة البطاقة الخلفية',
    'ارفق صورة شخصية',
    'ارفق المؤهل الثانوي',
    'ارفق شهادة التخرج',
  ];

  final Map<int, String> missingPhotoMessages = {
    0: 'من فضلك ارفق صورة البطاقة الأمامية',
    1: 'من فضلك ارفق صورة البطاقة الخلفية',
    2: 'من فضلك ارفق صورة شخصية',
    3: 'من فضلك ارفق صورة المؤهل الثانوي',
    4: 'من فضلك ارفق صورة شهادة التخرج',
  };

  final List<ComplaintModel> complaints = [
    ComplaintModel(id: 1, title: 'شكوي'),
    ComplaintModel(id: 2, title: 'مقترح'),
  ];

  // Picked photos storage
  final Map<int, File> pickedCardPhotos = {};

  // UI & input helpers
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController otherReasonController = TextEditingController();
  final ImagePicker picker = ImagePicker();

  // Flags
  bool isReasonsAvailable = false;

  // ==================== State-changing methods ====================

  void setCategory(StudentRequestCategory category) {
    this.category = category;
    isReasonsAvailable = checkIfReasonsAvailable(category);
  }

  void selectRequestReason(RequestReasonModel reason) {
    selectedRequestReason = reason;
    final isOtherReasonSelected = selectedRequestReason?.id == 50;
    emit(ChangeSelectedRequestReason(isOtherReasonSelected: isOtherReasonSelected));
  }

  void changeTransferOption(TransferOption option) {
    selectedTransferOption = option;
    selectedSection = null;
    selectedBranch = null;
    emit(TransferOptionChanged());
  }

  void selectSection(SectionsModel section) {
    selectedSection = section;
    emit(SelectSection());
  }

  void selectBranch(BranchModel branch) {
    selectedBranch = branch;
    emit(SelectBranch());
  }

  void selectUnionCard(UnionCardModel unionCard) {
    selectedUnionCard = unionCard;
    emit(UnionCardsSelected());
  }

  void selectPaymentSystem(PaymentSystemModel paymentSystem) {
    selectedPaymentSystem = paymentSystem;
    emit(PaymentSystemsSelected());
  }

  void selectComplaint(ComplaintModel complaint) {
    selectedComplaint = complaint;
    emit(ComplaintSelected());
  }

  void pickProof(File file) {
    selectedProof = file;
    emit(ProofPicked());
  }

  Future<void> pickCardPhoto(int index) async {
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      pickedCardPhotos[index] = File(pickedFile.path);
      emit(FilePickedUpdated());
    }
  }

  // ==================== Validation & sending ====================

  void validateAndSendCardRequest() {
    if (selectedUnionCard == null) {
      ToastHelper.showErrorToast('من فضلك اختر نوع الكارنيه');
      return;
    }

    for (int i = 0; i < cardTitles.length; i++) {
      if (!pickedCardPhotos.containsKey(i)) {
        ToastHelper.showErrorToast(missingPhotoMessages[i] ?? 'من فضلك ارفق الصورة المطلوبة');
        return;
      }
    }

    final CreateRequestModel request = CreateRequestModel(
      typeId: category!.id,
      studentCode: studentCode,
      reasonId: 50,
      cardId: selectedUnionCard?.id,
      nationalIdFront: pickedCardPhotos[0],
      nationalIdBack: pickedCardPhotos[1],
      pictureId: pickedCardPhotos[2],
      secondaryQualificationId: pickedCardPhotos[3],
      graduationCertificateId: pickedCardPhotos[4],
    );

    sendRequest(request: request);
  }

  void validateAndSendSwitchPaymentRequest() {
    if (selectedPaymentSystem == null) {
      ToastHelper.showErrorToast('من فضلك اختر نوع نظام الدفع');
      return;
    }

    final CreateRequestModel request = CreateRequestModel(
      typeId: category!.id,
      studentCode: studentCode,
      reasonId: 50,
      systemId: selectedPaymentSystem?.id,
    );

    sendRequest(request: request);
  }

  void validateAndSendComplaintRequest() {
    if (!(formKey.currentState?.validate() ?? false)) {
      return;
    }

    final CreateRequestModel request = CreateRequestModel(
      typeId: category!.id,
      studentCode: studentCode,
      reasonId: 50,
      studentReason: otherReasonController.text,
      complaintTypeId: selectedComplaint?.id,
    );

    sendRequest(request: request);
  }

  // ==================== Business logic ====================

  bool checkIfReasonsAvailable(StudentRequestCategory category) {
    const Set<int> reasonAvailableIds = {1, 2, 6, 8, 9, 10, 17};
    return reasonAvailableIds.contains(category.id);
  }

  // ==================== Async calls ====================

  Future<void> getRequestReasons({required String type}) async {
    emit(RequestReasonLoading());
    final response = await requestsRepo.getRequestReason(type: type);
    response.fold(
      (failure) => emit(RequestReasonFailure(failure.errorMessage)),
      (requestReasons) => emit(RequestReasonSuccess(requestReasons)),
    );
  }

  Future<void> getStudentInformation() async {
    emit(StudentInformationLoading());
    final response = await requestsRepo.getStudentInformation(studentCode: studentCode);
    response.fold(
      (failure) => emit(StudentInformationFailure(failure.errorMessage)),
      (studentInformation) => emit(StudentInformationSuccess(studentInformation)),
    );
  }

  Future<void> sendRequest({required CreateRequestModel request}) async {
    emit(SendRequestLoading());
    final response = await requestsRepo.createStudentRequest(request: request);
    response.fold(
      (failure) => emit(SendRequestFailure(failure.errorMessage)),
      (createRequestResponse) => emit(SendRequestSuccess(createRequestResponse)),
    );
  }

  Future<void> getSections() async {
    emit(SectionsLoading());
    final response = await requestsRepo.getSections(studentCode: studentCode);
    response.fold(
      (failure) => emit(SectionsFailure(failure.errorMessage)),
      (sections) => emit(SectionsSuccess(sections)),
    );
  }

  Future<void> getUnionCards() async {
    emit(UnionCardsLoading());
    final response = await requestsRepo.getUnionCards(studentCode: studentCode);
    response.fold(
      (failure) => emit(UnionCardsFailure(failure.errorMessage)),
      (unionCards) => emit(UnionCardsSuccess(unionCards)),
    );
  }

  Future<void> getPaymentSystems() async {
    emit(PaymentSystemsLoading());
    final response = await requestsRepo.getPaymentSystems(studentCode: studentCode);
    response.fold(
      (failure) => emit(PaymentSystemsFailure(failure.errorMessage)),
      (paymentSystems) => emit(PaymentSystemsSuccess(paymentSystems)),
    );
  }

  Future<void> getBranches() async {
    emit(BranchesLoading());
    final response = await requestsRepo.getBranches(studentCode: studentCode);
    response.fold(
      (failure) => emit(BranchesFailure(failure.errorMessage)),
      (branches) => emit(BranchesSuccess(branches)),
    );
  }

  Future<void> getStudentCategory() async {
    emit(StudentRequestLoading());
    final response = await requestsRepo.getStudentCategory(studentCode: studentCode);
    response.fold(
      (failure) => emit(StudentRequestFailure(failure.errorMessage)),
      (studentCategory) => emit(StudentRequestSuccess(studentCategory)),
    );
  }
}
