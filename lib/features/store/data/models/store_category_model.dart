class StoreCategoryModel {
  final int id;
  final String name;
  final String? mainImagePathUrl;

  StoreCategoryModel({
    required this.id,
    required this.name,
    this.mainImagePathUrl,
  });

  factory StoreCategoryModel.fromJson(Map<String, dynamic> json) {
    return StoreCategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      mainImagePathUrl: json['mainImagePathUrl'],
    );
  }

  static List<StoreCategoryModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => StoreCategoryModel.fromJson(json)).toList();
  }
}
