class GuestCategory {
  final int id;
  final String name;
  final String localDescription;
  final String? imageSmPathUrl;
  final String? imageLgPathUrl;
  final String vision;
  final String mission;
  final List<Goal> goals;
  final String teachingStaffDesc;
  final String certificateDesc;
  final String traineeJobDesc;
  final List<ImageModel> images;

  GuestCategory({
    required this.id,
    required this.name,
    required this.localDescription,
    required this.imageSmPathUrl,
    required this.imageLgPathUrl,
    required this.vision,
    required this.mission,
    required this.goals,
    required this.teachingStaffDesc,
    required this.certificateDesc,
    required this.traineeJobDesc,
    required this.images,
  });

  factory GuestCategory.fromJson(Map<String, dynamic> json) {
    var imagesFromJson = json['images'] as List<dynamic>? ?? [];
    List<ImageModel> imagesList = imagesFromJson.map((imageJson) => ImageModel.fromJson(imageJson as Map<String, dynamic>)).toList();

    var goalsFromJson = json['goals'] as List<dynamic>? ?? [];
    List<Goal> goalsList = goalsFromJson.map((goalJson) => Goal.fromJson(goalJson as Map<String, dynamic>)).toList();

    return GuestCategory(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'لا يوجد اسم',
      localDescription: json['localDescripton'] as String? ?? 'لا يوجد وصف محلي',
      imageSmPathUrl: json['imageSmPathUrl'] as String?,
      imageLgPathUrl: json['imageLgPathUrl'] as String?,
      vision: (json['vision'] as String?) ?? "الرؤية غير متوفرة",
      mission: (json['mission'] as String?) ?? "الرسالة غير متوفرة",
      goals: goalsList,
      teachingStaffDesc: (json['teachingStaffDesc'] as String?) ?? "تفاصيل أعضاء التدريس غير متوفرة",
      certificateDesc: (json['cerificateDesc'] as String?) ?? "تفاصيل الشهادة غير متوفرة",
      traineeJobDesc: (json['traineeJobDesc'] as String?) ?? "تفاصيل فرص العمل غير متوفرة",
      images: imagesList,
    );
  }
}

class Goal {
  final String name;

  Goal({required this.name});

  factory Goal.fromJson(Map<String, dynamic> json) {
    return Goal(
      name: json['name'] as String? ?? 'لا يوجد اسم للهدف',
    );
  }
}

class ImageModel {
  final String imagePath;

  ImageModel({required this.imagePath});

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      imagePath: json['imagePath'] as String? ?? 'لا يوجد مسار للصورة',
    );
  }
}
