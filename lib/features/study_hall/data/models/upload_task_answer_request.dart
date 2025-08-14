import 'dart:io';

import 'package:dio/dio.dart';

class UploadTaskAnswerRequest {
  final int courseTaskId;
  final File taskAnswerFile;

  UploadTaskAnswerRequest({required this.courseTaskId, required this.taskAnswerFile});

  Future<FormData> toFormData() async {
    return FormData.fromMap(
      {
        'courseTaskId': courseTaskId,
        'file': await MultipartFile.fromFile(
          taskAnswerFile.path,
          filename: taskAnswerFile.path.split(Platform.pathSeparator).last,
        ),
      },
    );
  }
}
