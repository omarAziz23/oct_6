class Semester {
  final String name;
  final int id;

  Semester({
    required this.name,
    required this.id,
  });

  factory Semester.fromJson(Map<String, dynamic> json) {
    return Semester(
      name: json['name'] ?? 'لا يوجد اسم',
      id: json['id'] ?? 0,
    );
  }

  static List<Semester> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => Semester.fromJson(json)).toList();
  }
}
