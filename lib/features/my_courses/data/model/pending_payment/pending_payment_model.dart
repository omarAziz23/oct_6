class PendingPaymentModel {
  final List<OrderItem> items;
  final num totalDiscount;
  final num totalPrice;

  PendingPaymentModel({
    required this.items,
    required this.totalDiscount,
    required this.totalPrice,
  });

  factory PendingPaymentModel.fromJson(Map<String, dynamic> json) {
    return PendingPaymentModel(
      items: List<OrderItem>.from(
        (json['items'] as List).map((e) => OrderItem.fromJson(e)),
      ),
      totalDiscount: (json['totalDiscount'] as num),
      totalPrice: (json['totalPrice'] as num),
    );
  }

  static List<PendingPaymentModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList.map((json) => PendingPaymentModel.fromJson(json)).toList();
  }
}

class OrderItem {
  final String itemName;
  final num itemPrice;
  final num quantity;

  OrderItem({
    required this.itemName,
    required this.itemPrice,
    required this.quantity,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      itemName: json['itemName'],
      itemPrice: (json['itemPrice'] as num),
      quantity: json['quantity'],
    );
  }
}
