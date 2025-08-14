class OrderRequest {
  final int id;
  final int clientId;
  final int payMethodId;
  final int branchId;
  final List<OrderDetail> requestOrderDetailEditDto;

  OrderRequest({
    required this.id,
    required this.clientId,
    required this.payMethodId,
    required this.branchId,
    required this.requestOrderDetailEditDto,
  });

  factory OrderRequest.fromJson(Map<String, dynamic> json) {
    return OrderRequest(
      id: json['id'] ?? 0,
      clientId: json['clientId'] ?? 0,
      payMethodId: json['payMethodId'] ?? 0,
      branchId: json['branchId'] ?? 0,
      requestOrderDetailEditDto:
          (json['requestOrderDetailEditDto'] as List<dynamic>?)?.map((e) => OrderDetail.fromJson(e as Map<String, dynamic>)).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'payMethodId': payMethodId,
      'branchId': branchId,
      'requestOrderDetailEditDto': requestOrderDetailEditDto.map((e) => e.toJson()).toList(),
    };
  }
}

class OrderDetail {
  final int id;
  final int courseId;
  final int productId;
  final int price;
  final int quantity;
  final int discount;
  final int discountType;

  OrderDetail({
    required this.id,
    required this.courseId,
    required this.productId,
    required this.price,
    required this.quantity,
    required this.discount,
    required this.discountType,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) {
    return OrderDetail(
      id: json['id'] ?? 0,
      courseId: json['courseId'] ?? 0,
      productId: json['productId'] ?? 0,
      price: json['price'] ?? 0,
      quantity: json['quantity'] ?? 0,
      discount: json['dicount'] ?? 0,
      discountType: json['dicountType'] ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'courseId': courseId,
      'productId': productId,
      'price': price,
      'quantity': quantity,
      'dicount': discount,
      'dicountType': discountType,
    };
  }
}
