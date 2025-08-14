class FilterCourseModel {
  final int id;
  final String name;
  final String mainImagePathUrl;
  final num price;
  final num discount;
  final num priceAfterDiscount;
  final double review;
  final String categoryName;

  FilterCourseModel({
    required this.id,
    required this.name,
    required this.mainImagePathUrl,
    required this.price,
    required this.discount,
    required this.priceAfterDiscount,
    required this.review,
    required this.categoryName,
  });

  factory FilterCourseModel.fromJson(Map<String, dynamic> json) {
    return FilterCourseModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      mainImagePathUrl: json['mainImagePathUrl'] ?? '',
      price: json['price'] ?? 0,
      discount: json['discount'] ?? 0,
      priceAfterDiscount: json['priceAfterDiscount'] ?? 0,
      review: json['review'] ?? 0,
      categoryName: json['categoryName'] ?? '',
    );
  }

  static List<FilterCourseModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => FilterCourseModel.fromJson(json)).toList();
  }
}
