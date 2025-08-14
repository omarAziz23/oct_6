class CheckEnrollmentCourseModel {
  final bool success;
  final bool data;
  final String message;
  final int statusCode;

  CheckEnrollmentCourseModel({
    required this.success,
    required this.data,
    required this.message,
    required this.statusCode,
  });

  factory CheckEnrollmentCourseModel.fromJson(Map<String, dynamic> json) {
    return CheckEnrollmentCourseModel(
      success: json['success'],
      data: json['data'],
      message: json['message'],
      statusCode: json['statusCode'],
    );
  }
}
