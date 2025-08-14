class AcademyBranchModel {
  final int id;
  final String name;
  final String address;
  final String description;
  final int sort;
  final String? facebook;
  final String? maps;

  AcademyBranchModel({
    required this.id,
    required this.name,
    required this.address,
    required this.description,
    required this.sort,
    required this.facebook,
    required this.maps,
  });

  factory AcademyBranchModel.fromJson(Map<String, dynamic> json) {
    return AcademyBranchModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? 'لا يوجد اسم للفرع',
      address: json['address'] as String? ?? 'لا يوجد عنوان',
      description: json['description'] as String? ?? 'لا يوجد وصف',
      sort: json['sort'] as int? ?? 0,
      facebook: json['facebook'] ,
      maps: json['maps'],
    );
  }

  static List<AcademyBranchModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => AcademyBranchModel.fromJson(json as Map<String, dynamic>)).toList();
  }
}
