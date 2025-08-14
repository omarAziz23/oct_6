class UserCategoryModel {
  final int id;
  final String name;
  final String localDescription;
  final String linkVideo;

  UserCategoryModel({
    required this.id,
    required this.name,
    required this.localDescription,
    required this.linkVideo,
  });

  factory UserCategoryModel.fromJson(Map<String, dynamic> json) {
    return UserCategoryModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'لا يوجد اسم',
      localDescription: json['localDescripton'] ?? 'لا يوجد وصف',
      linkVideo: json['linkVideo'],
    );
  }
}
