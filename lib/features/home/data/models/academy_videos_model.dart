class AcademyVideoModel {
  final int id;
  final String name;
  final String description;
  final String? videoUrl;
  final String? image;
  final int videoType;
  final String? videoMinute;

  AcademyVideoModel({
    required this.id,
    required this.name,
    required this.description,
    required this.videoUrl,
    required this.videoType,
    required this.image,
    required this.videoMinute,

  });

  factory AcademyVideoModel.fromJson(Map<String, dynamic> json) {
    return AcademyVideoModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'لا يوجد اسم',
      description: json['description'] ?? 'لا يوجد وصف',
      videoUrl: json['videoUrl'],
      videoType: json['videoType'] ?? 0,
      image: json['image'] ?? "",
      videoMinute: json['videoMinute'] ?? "0:00",
    );
  }

  static fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => AcademyVideoModel.fromJson(json)).toList();
  }
}
