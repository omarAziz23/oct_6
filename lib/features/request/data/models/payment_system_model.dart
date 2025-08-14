class PaymentSystemModel {
  final int id;
  final String name;

  PaymentSystemModel({
    required this.id,
    required this.name,
  });

  factory PaymentSystemModel.fromJson(Map<String, dynamic> json) {
    return PaymentSystemModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }

  static List<PaymentSystemModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => PaymentSystemModel.fromJson(json)).toList();
  }
}
