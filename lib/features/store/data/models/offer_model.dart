class OfferModel {
  final int id;
  final String name;
  final String shortDescription;
  final String mainImagePathUrl;

  OfferModel({
    required this.id,
    required this.name,
    required this.shortDescription,
    required this.mainImagePathUrl,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      shortDescription: json['shortDescription'] ?? '',
      mainImagePathUrl: json['mainImagePathUrl'] ?? '',
    );
  }

  static List<OfferModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => OfferModel.fromJson(json)).toList();
  }
}
