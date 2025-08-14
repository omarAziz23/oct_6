class StudentRequest {
  final String studentCode;
  final String status;

  StudentRequest({
    required this.studentCode,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'student_code': studentCode,
      'status': status,
    };
  }
}
