import 'package:hive/hive.dart';

part 'product_item_model.g.dart';

@HiveType(typeId: 1)
class ProductItemModel extends HiveObject {
  @HiveField(0)
  final int courseId;

  @HiveField(1)
  final String courseName;

  @HiveField(2)
  final String? mainImagePathUrl;

  @HiveField(3)
  final String categoryName;

  @HiveField(4)
  final int? discount;

  @HiveField(5)
  final int? discountTypeId;

  @HiveField(6)
  final String? discountType;

  @HiveField(7)
  final int? price;

  @HiveField(8)
  final int? priceAfterDiscount;

  @HiveField(9)
  final double review;

  ProductItemModel({
    required this.courseId,
    required this.courseName,
    required this.mainImagePathUrl,
    required this.categoryName,
    required this.discount,
    this.discountType,
    this.discountTypeId,
    required this.price,
    required this.priceAfterDiscount,
    required this.review,
  });
}
