class PendingPaymentRequestModel {
  final int pageNumber;
  final int pageSize;

  PendingPaymentRequestModel({required this.pageNumber, required this.pageSize});

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
    };
  }
}