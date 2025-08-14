class FilterResultRequest {
  final int pageNumber;
  final int pageSize;
  final num? categoryId;
  final num? offerId;
  final num? review;
  final num priceMin;
  final num priceMax;

  FilterResultRequest({
    required this.pageNumber,
    required this.pageSize,
    required this.categoryId,
    required this.offerId,
    required this.review,
    required this.priceMin,
    required this.priceMax,
  });

  Map<String, dynamic> toJson() {
    return {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      if (categoryId != null) 'categoryId': categoryId,
      if (offerId != null) 'offerId': offerId,
      if (review != null) 'review': review,
      if (priceMin != 0) 'priceMin': priceMin,
      if (priceMax != 10000) 'priceMax': priceMax,
    };
  }
}
