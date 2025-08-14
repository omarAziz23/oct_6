import 'package:hive_flutter/adapters.dart';
import 'package:october_6/features/store/data/models/product_item_model.dart';

class HiveHelper {
  static String orderDetailsBoxKey = 'cartOrders';

  static Future<void> initHive() async {
    await Hive.initFlutter();
    Hive.registerAdapter(ProductItemModelAdapter());
    await Hive.openBox<ProductItemModel>(orderDetailsBoxKey);
  }
}
