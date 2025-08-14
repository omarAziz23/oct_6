class RequestReasonModel {
  final int id;
  final String type;
  final String name;

  RequestReasonModel({
    required this.id,
    required this.type,
    required this.name,
  });

  factory RequestReasonModel.fromJson(Map<String, dynamic> json) {
    return RequestReasonModel(
      id: json['id'],
      type: json['type'],
      name: json['name'],
    );
  }

  static List<RequestReasonModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => RequestReasonModel.fromJson(json)).toList();
  }
}
