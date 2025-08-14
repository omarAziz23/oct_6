class ReviewsModel {
  final int id;
  final String review;
  final int point;
  final String clientName;
  final String? clientImage;

  ReviewsModel({
    required this.id,
    required this.review,
    required this.point,
    required this.clientName,
    this.clientImage,
  });

  factory ReviewsModel.fromJson(Map<String, dynamic> json) {
    return ReviewsModel(
      id: json['id'] ?? 0,
      review: json['review'] ?? 'لا يوجد',
      point: json['point'] ?? 0,
      clientName: json['clientName'] ?? 'لا يوجد',
      clientImage: json['clientImage'] as String?,
    );
  }
  // Convert a list of JSON objects to a list of Review instances
  static List<ReviewsModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => ReviewsModel.fromJson(json)).toList();
  }
}
