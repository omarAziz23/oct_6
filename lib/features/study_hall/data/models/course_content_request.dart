class CourseContentRequest {
  final int courseId;
  final int tabId;

  CourseContentRequest({required this.courseId, required this.tabId});

  Map<String, dynamic> toJson() {
    return {
      'courseId': courseId,
      'tabId': tabId,
    };
  }
}
