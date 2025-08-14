class RecentCourseModel {
  final int id;
  final String name;
  final String? mainImagePathUrl;
  final double price;
  final double discount;
  final double priceAfterDiscount;
  final double review;
  final String categoryName;

  RecentCourseModel({
    required this.id,
    required this.name,
    this.mainImagePathUrl,
    required this.price,
    required this.discount,
    required this.priceAfterDiscount,
    required this.review,
    required this.categoryName,
  });

  factory RecentCourseModel.fromJson(Map<String, dynamic> json) {
    return RecentCourseModel(
      id: json['id'],
      name: json['name'],
      mainImagePathUrl: json['mainImagePathUrl'],
      price: (json['price'] as num).toDouble(),
      discount: (json['discount'] as num).toDouble(),
      priceAfterDiscount: (json['priceAfterDiscount'] as num).toDouble(),
      review: json['review'] ?? 0,
      categoryName: json['categoryName'],
    );
  }

  static List<RecentCourseModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => RecentCourseModel.fromJson(json)).toList();
  }
}
