class EnrollmentCourseModel {
  final int courseId;
  final String courseName;
  final String? courseDescription;
  final String courseCategory;
  final String courseSemester;
  final String? courseImage;
  final int courseReview;
  final double? coursePrice;
  final int traineeCount;
  final bool isFavorite;

  EnrollmentCourseModel({
    required this.courseId,
    required this.courseName,
    this.courseDescription,
    required this.courseCategory,
    required this.courseSemester,
    this.courseImage,
    required this.courseReview,
    this.coursePrice,
    required this.traineeCount,
    required this.isFavorite,
  });

  factory EnrollmentCourseModel.fromJson(Map<String, dynamic> json) {
    return EnrollmentCourseModel(
      courseId: json['courseId'] ?? 0,
      courseName: json['courseName']?.toString().trim() ?? '',
      courseDescription: json['courseDescription']?.toString().trim() ?? '',
      courseCategory: json['courseCategory']?.toString().trim() ?? '',
      courseSemester: json['courseSemester']?.toString().trim() ?? '',
      courseImage: json['courseImage']?.toString().trim() ?? '',
      courseReview: json['courseReview'] ?? 0,
      coursePrice: json['courseprice'] != null
          ? double.tryParse(json['courseprice'].toString()) ?? 0.0
          : 0.0,
      traineeCount: json['traineeCount'] ?? 0,
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  static List<EnrollmentCourseModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => EnrollmentCourseModel.fromJson(json)).toList();
  }
}
