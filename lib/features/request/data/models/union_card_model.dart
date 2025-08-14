class UnionCardModel {
  final int id;
  final String name;

  UnionCardModel({
    required this.id,
    required this.name,
  });

  factory UnionCardModel.fromJson(Map<String, dynamic> json) {
    return UnionCardModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }

  static List<UnionCardModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => UnionCardModel.fromJson(json)).toList();
  }
}
