import 'package:hive/hive.dart';

part 'product_model.g.dart';

@HiveType(typeId: 1)
class ProductModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  double price;

  @HiveField(3)
  int stockQuantity;

  @HiveField(4)
  String categoryId;

  @HiveField(5)
  final DateTime createdAt;

  @HiveField(6)
  String? description;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.stockQuantity,
    required this.categoryId,
    DateTime? createdAt,
    this.description,
  }) : createdAt = createdAt ?? DateTime.now();

  bool isLowStock([int threshold = 5]) => stockQuantity <= threshold && stockQuantity > 0;
  bool get isOutOfStock => stockQuantity <= 0;

  ProductModel copyWith({
    String? name,
    double? price,
    int? stockQuantity,
    String? categoryId,
    String? description,
  }) {
    return ProductModel(
      id: id,
      name: name ?? this.name,
      price: price ?? this.price,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      categoryId: categoryId ?? this.categoryId,
      createdAt: createdAt,
      description: description ?? this.description,
    );
  }
}
