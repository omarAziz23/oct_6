import 'package:hive/hive.dart';
import 'package:october_6/core/helpers/hive_helper.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';

class StoreHive{
  static Box<ProductItemModel> get _box => Hive.box<ProductItemModel>(HiveHelper.orderDetailsBoxKey);

  static List<ProductItemModel> loadOrders() {
    return _box.values.toList();
  }

  static Future<void> addOrder({required ProductItemModel product}) async {
    await _box.put(product.courseId, product);
  }

  static Future<void> removeOrder(int courseId) async {
    await _box.delete(courseId);
  }

  static Future<void> clearHiveBox() async {
    await _box.clear();
  }

  static bool isCourseInHive(int courseId) {
    return _box.containsKey(courseId);
  }
}