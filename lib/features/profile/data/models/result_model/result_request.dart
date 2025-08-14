class ResultRequest {
  final String studentCode;

  ResultRequest({required this.studentCode});

  Map<String, dynamic> toJson() {
    return {
      'student_code': studentCode,
    };
  }
}
