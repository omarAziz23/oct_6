class StoreOrderRequest {
  final int id;
  final int clientId;
  final int payMethodId;
  final int branchId;
  final List<StoreOrderRequestDto> storeOrderRequestDto;

  StoreOrderRequest({
    required this.id,
    required this.clientId,
    required this.payMethodId,
    required this.branchId,
    required this.storeOrderRequestDto,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'payMethodId': payMethodId,
      'branchId': branchId,
      'requestOrderDetailEditDto': storeOrderRequestDto.map((e) => e.toJson()).toList(),
    };
  }
}

class StoreOrderRequestDto {
  final int id;
  final int courseId;
  final int productId;
  final double price;
  final int quantity;
  final double discount;
  final int discountType;

  StoreOrderRequestDto({
    required this.id,
    required this.courseId,
    required this.productId,
    required this.price,
    required this.quantity,
    required this.discount,
    required this.discountType,
  });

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
