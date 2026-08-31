import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../products/data/models/product_model.dart';

/// A single notification item.
class AppNotification {
  final String id;
  final String productId;
  final String productName;
  final String categoryId;
  final DateTime createdAt;
  final bool isRead;

  const AppNotification({
    required this.id,
    required this.productId,
    required this.productName,
    required this.categoryId,
    required this.createdAt,
    this.isRead = false,
  });

  AppNotification copyWith({bool? isRead}) {
    return AppNotification(
      id: id,
      productId: productId,
      productName: productName,
      categoryId: categoryId,
      createdAt: createdAt,
      isRead: isRead ?? this.isRead,
    );
  }
}

class NotificationsState {
  final List<AppNotification> notifications;

  const NotificationsState({this.notifications = const []});

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  NotificationsState copyWith({List<AppNotification>? notifications}) {
    return NotificationsState(notifications: notifications ?? this.notifications);
  }
}

/// Cubit that tracks out-of-stock product notifications.
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(const NotificationsState());

  /// Call this whenever the products list changes to sync notifications.
  void syncFromProducts(List<ProductModel> products) {
    final outOfStock = products.where((p) => p.isOutOfStock).toList();
    final currentIds = state.notifications.map((n) => n.productId).toSet();

    final updated = List<AppNotification>.from(state.notifications);

    // Add new notifications for newly out-of-stock products
    for (final product in outOfStock) {
      if (!currentIds.contains(product.id)) {
        updated.insert(
          0,
          AppNotification(
            id: '${product.id}_oos',
            productId: product.id,
            productName: product.name,
            categoryId: product.categoryId,
            createdAt: DateTime.now(),
          ),
        );
      }
    }

    // Remove notifications for products that are no longer out-of-stock
    final outOfStockIds = outOfStock.map((p) => p.id).toSet();
    updated.removeWhere((n) => !outOfStockIds.contains(n.productId));

    emit(state.copyWith(notifications: updated));
  }

  void markAsRead(String notificationId) {
    final updated = state.notifications
        .map((n) => n.id == notificationId ? n.copyWith(isRead: true) : n)
        .toList();
    emit(state.copyWith(notifications: updated));
  }

  void markAllAsRead() {
    final updated = state.notifications.map((n) => n.copyWith(isRead: true)).toList();
    emit(state.copyWith(notifications: updated));
  }

  void clearAll() {
    emit(const NotificationsState());
  }
}
