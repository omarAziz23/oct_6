class CategoryCourse {
  final int id;
  final String name;
  final String shortDescription;
  final String mainImagePathUrl;
  final int review;
  final int traineeCount;

  CategoryCourse({
    required this.id,
    required this.name,
    required this.shortDescription,
    required this.mainImagePathUrl,
    required this.review,
    required this.traineeCount,
  });

  factory CategoryCourse.fromJson(Map<String, dynamic> json) {
    return CategoryCourse(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'لا يوجد اسم',
      shortDescription: json['shortDescription'] as String? ?? 'لا يوجد وصف',
      mainImagePathUrl: json['mainImagePathUrl'] as String? ?? 'لا يوجد صورة',
      review: json['review'] as int? ?? 0,
      traineeCount: json['traineeCount'] as int? ?? 0,
    );
  }

  static List<CategoryCourse> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => CategoryCourse.fromJson(json)).toList();
  }
}
