import 'dart:io';
import 'package:dio/dio.dart';

class RegisterCourseQuestionRequest {
  final int courseId;
  final String question;
  final File? questionFile;

  RegisterCourseQuestionRequest({
    required this.courseId,
    required this.question,
    this.questionFile,
  });

  Future<FormData> toFormData() async {
    final formDataMap = {
      'CourseId': courseId,
      'Question': question,
    };

    if (questionFile != null) {
      formDataMap['File'] = await MultipartFile.fromFile(
        questionFile!.path,
        filename: questionFile!.path.split(Platform.pathSeparator).last,
      );
    }

    return FormData.fromMap(formDataMap);
  }
}
