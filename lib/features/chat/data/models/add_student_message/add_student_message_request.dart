import 'dart:io';
import 'package:dio/dio.dart';

class AddStudentMessageRequest {
  final String studentCode;
  final String channelId;
  final String message;
  final File? file;

  AddStudentMessageRequest({
    required this.studentCode,
    required this.channelId,
    required this.message,
    required this.file,
  });

  Future<FormData> toFormData() async {
    final Map<String, dynamic> data = {
      'student_code': studentCode,
      'channel_id': channelId,
      'message': message,
    };

    if (file != null) {
      data['file_id'] = await MultipartFile.fromFile(
        file!.path,
        filename: file!.path.split(Platform.pathSeparator).last,
      );
    }

    return FormData.fromMap(data);
  }
}
