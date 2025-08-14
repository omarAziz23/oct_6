class OnlineCourseModel {
  final int courseId;
  final String courseName;
  final String courseCategory;
  final String courseImage;
  final int courseReview;
  final int traineeCount;
  final bool isFavorite;

  OnlineCourseModel({
    required this.courseId,
    required this.courseName,
    required this.courseCategory,
    required this.courseImage,
    required this.courseReview,
    required this.traineeCount,
    required this.isFavorite,
  });

  factory OnlineCourseModel.fromJson(Map<String, dynamic> json) {
    return OnlineCourseModel(
      courseId: json['courseId'] is int ? json['courseId'] : 0,
      courseName: (json['courseName'] as String? ?? '').trim(),
      courseCategory: json['courseCategory'] as String? ?? 'Unknown',
      courseImage: json['courseImage'] as String? ?? '',
      courseReview: json['courseReview'] is int ? json['courseReview'] : 0,
      traineeCount: json['traineeCount'] is int ? json['traineeCount'] : 0,
      isFavorite: json['isFavorite'] is bool ? json['isFavorite'] : false,
    );
  }

  static List<OnlineCourseModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => OnlineCourseModel.fromJson(json)).toList();
  }

  OnlineCourseModel copyWith({
    int? courseId,
    String? courseName,
    String? courseCategory,
    String? courseImage,
    int? courseReview,
    int? traineeCount,
    bool? isFavorite,
  }) {
    return OnlineCourseModel(
      courseId: courseId ?? this.courseId,
      courseName: courseName ?? this.courseName,
      courseCategory: courseCategory ?? this.courseCategory,
      courseImage: courseImage ?? this.courseImage,
      courseReview: courseReview ?? this.courseReview,
      traineeCount: traineeCount ?? this.traineeCount,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
