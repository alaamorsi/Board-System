import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/order_model.dart';
import '../../../../core/storage/hive_service.dart';
import '../../../products/presentation/cubit/products_cubit.dart';

class OrdersState {
  final List<OrderModel> orders;

  const OrdersState({this.orders = const []});

  /// Orders placed today.
  List<OrderModel> get todayOrders {
    final now = DateTime.now();
    return orders
        .where((o) =>
            o.createdAt.year == now.year &&
            o.createdAt.month == now.month &&
            o.createdAt.day == now.day)
        .toList();
  }

  /// Orders placed yesterday.
  List<OrderModel> get yesterdayOrders {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return orders
        .where((o) =>
            o.createdAt.year == yesterday.year &&
            o.createdAt.month == yesterday.month &&
            o.createdAt.day == yesterday.day)
        .toList();
  }

  /// Orders from the last 7 days.
  List<OrderModel> get weekOrders {
    final weekAgo = DateTime.now().subtract(const Duration(days: 7));
    return orders.where((o) => o.createdAt.isAfter(weekAgo)).toList();
  }

  /// Total days in the current calendar month (28, 29, 30, or 31).
  int get daysInCurrentMonth {
    final now = DateTime.now();
    return DateTime(now.year, now.month + 1, 0).day;
  }

  /// Orders from Day 1 to the end of the current calendar month.
  List<OrderModel> get monthOrders {
    final now = DateTime.now();
    return orders
        .where((o) =>
            o.createdAt.year == now.year &&
            o.createdAt.month == now.month)
        .toList();
  }

  /// Total revenue for today.
  double get todayRevenue =>
      todayOrders.fold(0.0, (sum, o) => sum + o.totalPrice);

  /// Total revenue for yesterday.
  double get yesterdayRevenue =>
      yesterdayOrders.fold(0.0, (sum, o) => sum + o.totalPrice);

  /// Revenue per day for the last 7 days (map of date string → total).
  Map<String, double> get dailyRevenueLastWeek {
    final map = <String, double>{};
    final now = DateTime.now();
    for (int i = 6; i >= 0; i--) {
      final day = now.subtract(Duration(days: i));
      final key =
          '${day.month.toString().padLeft(2, '0')}/${day.day.toString().padLeft(2, '0')}';
      map[key] = 0;
    }
    for (final order in weekOrders) {
      final key =
          '${order.createdAt.month.toString().padLeft(2, '0')}/${order.createdAt.day.toString().padLeft(2, '0')}';
      if (map.containsKey(key)) {
        map[key] = map[key]! + order.totalPrice;
      }
    }
    return map;
  }

  /// Revenue per day for current calendar month (from Day 1 to Day 28/29/30/31).
  Map<String, double> get dailyRevenueCurrentMonth {
    final map = <String, double>{};
    final now = DateTime.now();
    final totalDays = daysInCurrentMonth;

    for (int day = 1; day <= totalDays; day++) {
      final key =
          '${now.month.toString().padLeft(2, '0')}/${day.toString().padLeft(2, '0')}';
      map[key] = 0.0;
    }
    for (final order in monthOrders) {
      final key =
          '${order.createdAt.month.toString().padLeft(2, '0')}/${order.createdAt.day.toString().padLeft(2, '0')}';
      if (map.containsKey(key)) {
        map[key] = map[key]! + order.totalPrice;
      }
    }
    return map;
  }

  /// Alias for dailyRevenueCurrentMonth
  Map<String, double> get dailyRevenueLastMonth => dailyRevenueCurrentMonth;

  /// Total revenue for current calendar month.
  double get monthRevenue =>
      monthOrders.fold(0.0, (sum, o) => sum + o.totalPrice);

  /// Average daily revenue for current month (revenue / days in month).
  double get avgDailyRevenue => monthOrders.isEmpty ? 0 : monthRevenue / daysInCurrentMonth;

  /// Top selling products by quantity for current month.
  List<MapEntry<String, int>> get topSellingProducts {
    final map = <String, int>{};
    for (final order in monthOrders) {
      for (final item in order.items) {
        map[item.productName] =
            (map[item.productName] ?? 0) + item.quantity;
      }
    }
    final sorted = map.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return sorted.take(10).toList();
  }

  OrdersState copyWith({List<OrderModel>? orders}) {
    return OrdersState(orders: orders ?? this.orders);
  }
}

class OrdersCubit extends Cubit<OrdersState> {
  final ProductsCubit _productsCubit;

  OrdersCubit(this._productsCubit) : super(const OrdersState()) {
    _loadFromHive();
  }

  void _loadFromHive() {
    final orders = HiveService.ordersBox.values.toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    emit(state.copyWith(orders: orders));
  }

  /// Create a new order and deduct stock for each item.
  Future<void> createOrder(OrderModel order) async {
    // Save order
    await HiveService.ordersBox.put(order.id, order);

    // Deduct stock for each item
    for (final item in order.items) {
      await _productsCubit.reduceStock(item.productId, item.quantity);
    }

    _loadFromHive();
  }

  /// Delete an order and restore stock for each item.
  Future<void> deleteOrder(String id) async {
    final order = HiveService.ordersBox.get(id);
    if (order != null) {
      // Restore stock for every item in the deleted order
      for (final item in order.items) {
        await _productsCubit.restoreStock(item.productId, item.quantity);
      }
      await HiveService.ordersBox.delete(id);
    }
    _loadFromHive();
  }

  /// Update the status of an existing order.
  Future<void> updateOrderStatus(String id, OrderStatus status) async {
    final existing = HiveService.ordersBox.get(id);
    if (existing != null) {
      final updated = existing.copyWith(status: status);
      await HiveService.ordersBox.put(id, updated);
      _loadFromHive();
    }
  }

  /// Refresh from Hive (useful after external changes).
  void refresh() => _loadFromHive();
}
