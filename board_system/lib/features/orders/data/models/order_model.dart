import 'package:hive/hive.dart';

part 'order_model.g.dart';

/// Status of an order in the system.
enum OrderStatus {
  pending,
  completed,
  cancelled,
}

@HiveType(typeId: 2)
class OrderItemModel {
  @HiveField(0)
  final String productId;

  @HiveField(1)
  final String productName;

  @HiveField(2)
  final double unitPrice;

  @HiveField(3)
  final int quantity;

  OrderItemModel({
    required this.productId,
    required this.productName,
    required this.unitPrice,
    required this.quantity,
  });

  double get total => unitPrice * quantity;
}

@HiveType(typeId: 3)
class OrderModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final List<OrderItemModel> items;

  @HiveField(2)
  final double totalPrice;

  @HiveField(3)
  final DateTime createdAt;

  /// Order status — stored as int index in Hive for simplicity.
  @HiveField(4)
  final int statusIndex;

  OrderModel({
    required this.id,
    required this.items,
    required this.totalPrice,
    DateTime? createdAt,
    OrderStatus status = OrderStatus.pending,
  })  : createdAt = createdAt ?? DateTime.now(),
        statusIndex = status.index;

  OrderStatus get status => OrderStatus.values[statusIndex];

  OrderModel copyWith({OrderStatus? status}) {
    return OrderModel(
      id: id,
      items: items,
      totalPrice: totalPrice,
      createdAt: createdAt,
      status: status ?? this.status,
    );
  }
}
