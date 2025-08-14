class SchoolSupplyModel {
  final int id;
  final String name;
  final String? shortDescription;
  final String categoryName;
  final String? mainImagePathUrl;
  final num? price;
  final num? discount;
  final num? priceAfterDiscount;
  final double review;

  SchoolSupplyModel({
    required this.id,
    required this.name,
    this.shortDescription,
    required this.categoryName,
    this.mainImagePathUrl,
    this.price,
    this.discount,
    this.priceAfterDiscount,
    required this.review,
  });

  factory SchoolSupplyModel.fromJson(Map<String, dynamic> json) {
    return SchoolSupplyModel(
      id: json['id'],
      name: json['name'],
      shortDescription: json['shortDescription'],
      categoryName: json['categoryName'] ?? '',
      mainImagePathUrl: json['mainImagePathUrl'],
      price: json['price'],
      discount: json['discount'],
      priceAfterDiscount: json['priceAfterDiscount'],
      review: json['review'] ?? 0,
    );
  }

  static List<SchoolSupplyModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => SchoolSupplyModel.fromJson(json)).toList();
  }
}
