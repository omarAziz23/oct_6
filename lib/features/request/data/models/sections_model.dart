class SectionsModel {
  final int id;
  final String name;
  final String description;
  final String vision;
  final String message;
  final String certificate;
  final String objectives;
  final String facultyMembers;
  final String graduateJobDescription;
  final String picture;
  final List<GalleryImage> gallery;

  SectionsModel({
    required this.id,
    required this.name,
    required this.description,
    required this.vision,
    required this.message,
    required this.certificate,
    required this.objectives,
    required this.facultyMembers,
    required this.graduateJobDescription,
    required this.picture,
    required this.gallery,
  });

  factory SectionsModel.fromJson(Map<String, dynamic> json) {
    return SectionsModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      vision: json['vision'],
      message: json['message'],
      certificate: json['certificate'],
      objectives: json['objectives '],
      facultyMembers: json['faculty_members'],
      graduateJobDescription: json['graduate_job_description'],
      picture: json['picture'],
      gallery: (json['gallery'] as List<dynamic>).map((e) => GalleryImage.fromJson(e)).toList(),
    );
  }

  static List<SectionsModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => SectionsModel.fromJson(json)).toList();
  }

  @override
  String toString() => name;
}

class GalleryImage {
  final int parentId;
  final String picture;

  GalleryImage({
    required this.parentId,
    required this.picture,
  });

  factory GalleryImage.fromJson(Map<String, dynamic> json) {
    return GalleryImage(
      parentId: json['parent_id'],
      picture: json['picture'],
    );
  }
}
