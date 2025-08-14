class CategoryCourseRequest {
  final List<int> categoryId;
  final List<int> semesterId;

  CategoryCourseRequest({
    required this.categoryId,
    required this.semesterId,
  });

  Map<String, dynamic> toJson() {
    return {
      'categoryId': categoryId,
      'semesterId': semesterId,
    };
  }
}