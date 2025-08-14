class CourseReviewRequest {
  final int courseId;
  final int point;
  final String review;

  CourseReviewRequest({
    required this.courseId,
    required this.point,
    required this.review,
  });

  Map<String, dynamic> toJson() {
    return {
      'courseId': courseId,
      'point': point,
      'review': review,
    };
  }
}
