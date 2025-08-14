class RequestCategoryModel {
  final int id;
  final String category;
  final List<StudentRequestCategory> categories;

  RequestCategoryModel({
    required this.id,
    required this.category,
    required this.categories,
  });

  factory RequestCategoryModel.fromJson(Map<String, dynamic> json) {
    return RequestCategoryModel(
      id: json['id'],
      category: json['category'],
      categories: List<StudentRequestCategory>.from(json['child'].map((x) => StudentRequestCategory.fromJson(x))),
    );
  }

  static fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => RequestCategoryModel.fromJson(json)).toList();
  }
}

class StudentRequestCategory {
  final int id;
  final String name;
  final String icon;

  StudentRequestCategory({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory StudentRequestCategory.fromJson(Map<String, dynamic> json) {
    return StudentRequestCategory(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
    );
  }
}
