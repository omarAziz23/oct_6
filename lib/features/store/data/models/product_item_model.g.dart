// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_item_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ProductItemModelAdapter extends TypeAdapter<ProductItemModel> {
  @override
  final int typeId = 1;

  @override
  ProductItemModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return ProductItemModel(
      courseId: fields[0] as int,
      courseName: fields[1] as String,
      mainImagePathUrl: fields[2] as String?,
      categoryName: fields[3] as String,
      discount: fields[4] as int?,
      discountType: fields[6] as String?,
      discountTypeId: fields[5] as int?,
      price: fields[7] as int?,
      priceAfterDiscount: fields[8] as int?,
      review: fields[9] as double,
    );
  }

  @override
  void write(BinaryWriter writer, ProductItemModel obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.courseId)
      ..writeByte(1)
      ..write(obj.courseName)
      ..writeByte(2)
      ..write(obj.mainImagePathUrl)
      ..writeByte(3)
      ..write(obj.categoryName)
      ..writeByte(4)
      ..write(obj.discount)
      ..writeByte(5)
      ..write(obj.discountTypeId)
      ..writeByte(6)
      ..write(obj.discountType)
      ..writeByte(7)
      ..write(obj.price)
      ..writeByte(8)
      ..write(obj.priceAfterDiscount)
      ..writeByte(9)
      ..write(obj.review);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProductItemModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
