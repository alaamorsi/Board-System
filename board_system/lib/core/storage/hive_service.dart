import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../../features/products/data/models/category_model.dart';
import '../../features/products/data/models/product_model.dart';
import '../../features/orders/data/models/order_model.dart';

/// Initializes Hive and provides access to all boxes.
class HiveService {
  HiveService._();

  static const String _categoriesBoxName = 'categories';
  static const String _productsBoxName = 'products';
  static const String _ordersBoxName = 'orders';
  static const String _settingsBoxName = 'settings';

  static late Box<CategoryModel> categoriesBox;
  static late Box<ProductModel> productsBox;
  static late Box<OrderModel> ordersBox;
  static late Box<String> settingsBox;

  /// Call once before runApp.
  static Future<void> init() async {
    if (kIsWeb) {
      // Web: no file system, use default
      await Hive.initFlutter();
    } else {
      // Desktop/mobile: use app support directory (avoids OneDrive issues)
      final appDir = await getApplicationSupportDirectory();
      Hive.init(appDir.path);
    }

    // Register adapters
    Hive.registerAdapter(CategoryModelAdapter());
    Hive.registerAdapter(ProductModelAdapter());
    Hive.registerAdapter(OrderItemModelAdapter());
    Hive.registerAdapter(OrderModelAdapter());

    // Open boxes
    categoriesBox = await Hive.openBox<CategoryModel>(_categoriesBoxName);
    productsBox = await Hive.openBox<ProductModel>(_productsBoxName);
    ordersBox = await Hive.openBox<OrderModel>(_ordersBoxName);
    settingsBox = await Hive.openBox<String>(_settingsBoxName);
  }
}
