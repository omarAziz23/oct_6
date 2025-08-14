import 'dart:io';

import 'package:dio/dio.dart';

class CreateRequestModel {
  final int typeId;
  final String studentCode;
  final int reasonId;
  final String? studentReason;
  final File? studentProof;
  final int? sectionId;
  final int? branchId;
  final int? cardId;
  final File? nationalIdFront;
  final File? nationalIdBack;
  final File? pictureId;
  final File? secondaryQualificationId;
  final File? graduationCertificateId;
  final int? systemId;
  final int? complaintTypeId;

  CreateRequestModel({
    required this.typeId,
    required this.studentCode,
    required this.reasonId,
    this.studentReason,
    this.studentProof,
    this.sectionId,
    this.branchId,
    this.cardId,
    this.nationalIdFront,
    this.nationalIdBack,
    this.pictureId,
    this.secondaryQualificationId,
    this.graduationCertificateId,
    this.systemId,
    this.complaintTypeId,
  });

  Future<FormData> toFormData() async {
    final Map<String, dynamic> formMap = {
      'type_id': typeId,
      'student_code': studentCode,
      'reason_id': reasonId,
    };

    if (sectionId != null) {
      formMap['section_id'] = sectionId;
    }

    if (branchId != null) {
      formMap['branch_id'] = branchId;
    }

    if (cardId != null) {
      formMap['card_id'] = cardId;
    }

    if (systemId != null) {
      formMap['system_id'] = systemId;
    }

    if (complaintTypeId != null) {
      formMap['type'] = complaintTypeId;
    }

    if (reasonId == 50) {
      if (studentReason?.isNotEmpty ?? false) {
        formMap['student_reason'] = studentReason;
      }
    } else {
      if (studentProof != null && await studentProof!.exists()) {
        formMap['file_id'] = await MultipartFile.fromFile(
          studentProof!.path,
          filename: studentProof!.path.split('/').last,
        );
      }
    }

    // Add files if exist
    if (nationalIdFront != null && await nationalIdFront!.exists()) {
      formMap['national_id_front'] = await MultipartFile.fromFile(
        nationalIdFront!.path,
        filename: nationalIdFront!.path.split('/').last,
      );
    }

    if (nationalIdBack != null && await nationalIdBack!.exists()) {
      formMap['national_id_back'] = await MultipartFile.fromFile(
        nationalIdBack!.path,
        filename: nationalIdBack!.path.split('/').last,
      );
    }

    if (pictureId != null && await pictureId!.exists()) {
      formMap['picture_id'] = await MultipartFile.fromFile(
        pictureId!.path,
        filename: pictureId!.path.split('/').last,
      );
    }

    if (secondaryQualificationId != null && await secondaryQualificationId!.exists()) {
      formMap['secondary_qualification_id'] = await MultipartFile.fromFile(
        secondaryQualificationId!.path,
        filename: secondaryQualificationId!.path.split('/').last,
      );
    }

    if (graduationCertificateId != null && await graduationCertificateId!.exists()) {
      formMap['graduation_certificate_id'] = await MultipartFile.fromFile(
        graduationCertificateId!.path,
        filename: graduationCertificateId!.path.split('/').last,
      );
    }

    return FormData.fromMap(formMap);
  }
}
