class FilterOptions {
  final num? categoryId;
  final num? offerId;
  final num? review;
  final num priceMin;
  final num priceMax;

  FilterOptions({
    required this.categoryId,
    required this.offerId,
    required this.review,
    required this.priceMin,
    required this.priceMax,
  });
}
