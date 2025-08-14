class FavoriteCourseModel {
  final num courseId;
  final String courseName;
  final String courseDescription;
  final String courseCategory;
  final String courseSemester;
  final String courseImage;
  final num courseReview;
  final num? coursePrice;
  final num traineeCount;

  FavoriteCourseModel({
    required this.courseId,
    required this.courseName,
    required this.courseDescription,
    required this.courseCategory,
    required this.courseSemester,
    required this.courseImage,
    required this.courseReview,
    this.coursePrice,
    required this.traineeCount,
  });

  factory FavoriteCourseModel.fromJson(Map<String, dynamic> json) {
    return FavoriteCourseModel(
      courseId: json['courseId'],
      courseName: json['courseName'].toString().trim(),
      courseDescription: json['courseDescription']?.toString().trim() ?? '',
      courseCategory: json['courseCategory'] ?? '',
      courseSemester: json['courseSemester'] ?? '',
      courseImage: json['courseImage']?.toString().trim() ?? '',
      courseReview: json['courseReview'] ?? 0,
      coursePrice: json['courseprice'] != null ? double.tryParse(json['courseprice'].toString()) : null,
      traineeCount: json['traineeCount'] ?? 0,
    );
  }

  static List<FavoriteCourseModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => FavoriteCourseModel.fromJson(json)).toList();
  }
}
