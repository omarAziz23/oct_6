class CourseCategoryModel {
  final int id;
  final String name;
  final String description;
  final String imageSm;
  final String imageLg;

  CourseCategoryModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageSm,
    required this.imageLg,
  });

  factory CourseCategoryModel.fromJson(Map<String, dynamic> json) {
    return CourseCategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'لا يوجد اسم',
      description: json['description'] ?? 'لا يوجد وصف',
      imageSm: json['imageSm'] ?? 'لا يوجد صورة',
      imageLg: json['imageLg'] ?? 'لا يوجد صورة',
    );
  }

  // Convert a list of JSON objects to a list of Categories instances
  static List<CourseCategoryModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => CourseCategoryModel.fromJson(json)).toList();
  }
}
