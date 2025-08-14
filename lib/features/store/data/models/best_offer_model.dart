class BestOfferModel {
  final int courseId;
  final String courseName;
  final String? mainImagePathUrl;
  final num? price;
  final num? discount;
  final String? discountType;
  final int? discountTypeId;
  final num? priceAfterDiscount;
  final double review;
  final String categoryName;

  BestOfferModel({
    required this.courseId,
    required this.courseName,
    this.mainImagePathUrl,
    this.price,
    this.discount,
    this.discountType,
    this.discountTypeId,
    this.priceAfterDiscount,
    required this.review,
    required this.categoryName,
  });

  factory BestOfferModel.fromJson(Map<String, dynamic> json) {
    return BestOfferModel(
      courseId: json['coureId'],
      courseName: json['courseName'],
      mainImagePathUrl: json['mainImagePathUrl'],
      price: json['price'],
      discount: json['discount'],
      discountType: json['discountType'],
      discountTypeId: json['discountTypeId'],
      priceAfterDiscount: json['priceAfterDiscount'],
      review: json['review'] ?? 0,
      categoryName: json['categoryName'],
    );
  }

  static List<BestOfferModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => BestOfferModel.fromJson(json)).toList();
  }
}
