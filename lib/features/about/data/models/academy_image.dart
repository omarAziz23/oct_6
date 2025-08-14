class AcademyImage {
  final int id;
  final String image;
  final String description;
  final int type;

  AcademyImage({
    required this.id,
    required this.image,
    required this.description,
    required this.type,
  });

  factory AcademyImage.fromJson(Map<String, dynamic> json) {
    return AcademyImage(
      id: json['id'] as int? ?? 0,
      image: json['image'] as String? ?? 'لا توجد صورة',
      description: json['description'] as String? ?? 'لا يوجد وصف للصورة',
      type: json['type'] as int? ?? 0,
    );
  }

  static List<AcademyImage> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => AcademyImage.fromJson(json as Map<String, dynamic>)).toList();
  }
}
