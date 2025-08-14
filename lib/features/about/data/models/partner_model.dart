class Partner {
  final int id;
  final String image;
  final int sort;

  Partner({
    required this.id,
    required this.image,
    required this.sort,
  });

  factory Partner.fromJson(Map<String, dynamic> json) {
    return Partner(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String? ?? 'لا توجد صورة للشريك',
      sort: json['sort'] as int? ?? 0,
    );
  }

  static List<Partner> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => Partner.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
