import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../../data/models/order_model.dart';
import '../cubit/orders_cubit.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../../../l10n/app_localizations.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  const OrderCard({super.key, required this.order});

  Color _statusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return AppColors.warning;
      case OrderStatus.completed:
        return AppColors.success;
      case OrderStatus.cancelled:
        return AppColors.error;
    }
  }

  String _statusLabel(OrderStatus status, AppLocalizations t) {
    switch (status) {
      case OrderStatus.pending:
        return t.statusPending;
      case OrderStatus.completed:
        return t.statusCompleted;
      case OrderStatus.cancelled:
        return t.statusCancelled;
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final currency = context.watch<SettingsCubit>().state.currencyCode;
    final time =
        '${order.createdAt.hour.toString().padLeft(2, '0')}:${order.createdAt.minute.toString().padLeft(2, '0')}';
    final dateStr =
        '${order.createdAt.year}-${order.createdAt.month.toString().padLeft(2, '0')}-${order.createdAt.day.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ExpansionTile(
        leading: const Icon(Icons.receipt),
        title: Row(
          children: [
            Text(t.orderHash(order.id.length > 4 ? order.id.substring(order.id.length - 4) : order.id)),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: _statusColor(order.status).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _statusColor(order.status).withValues(alpha: 0.5)),
              ),
              child: Text(
                _statusLabel(order.status, t),
                style: TextStyle(
                  color: _statusColor(order.status),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        subtitle: Text('$dateStr $time — ${t.priceWithCurrency(order.totalPrice.toStringAsFixed(2), currency)}'),
        children: [
          ...order.items.map(
            (item) => ListTile(
              dense: true,
              title: Text(item.productName),
              trailing: Text(
                t.itemTotalCalculation(
                  item.quantity,
                  t.priceWithCurrency(item.unitPrice.toStringAsFixed(2), currency),
                  t.priceWithCurrency(item.total.toStringAsFixed(2), currency),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  t.totalWithPrice(t.priceWithCurrency(order.totalPrice.toStringAsFixed(2), currency)),
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    // ── Status Selector (Icon + "Status" / "الحالة" Word) ──
                    PopupMenuButton<OrderStatus>(
                      tooltip: t.orderStatus,
                      onSelected: (newStatus) {
                        context.read<OrdersCubit>().updateOrderStatus(order.id, newStatus);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.edit_note,
                              size: 18,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              t.orderStatus,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      itemBuilder: (ctx) => [
                        PopupMenuItem(
                          value: OrderStatus.pending,
                          child: Text(t.statusPending),
                        ),
                        PopupMenuItem(
                          value: OrderStatus.completed,
                          child: Text(t.statusCompleted),
                        ),
                        PopupMenuItem(
                          value: OrderStatus.cancelled,
                          child: Text(t.statusCancelled),
                        ),
                      ],
                    ),
                    const SizedBox(width: 8),
                    // ── Delete Button with confirmation ──
                    TextButton.icon(
                      icon: const Icon(Icons.delete, size: 18),
                      label: Text(t.delete),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.error,
                      ),
                      onPressed: () => _confirmDelete(context, t),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, AppLocalizations t) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: Text(t.delete),
        content: Text(t.deleteOrderConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(t.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () {
              Navigator.pop(dialogCtx);
              context.read<OrdersCubit>().deleteOrder(order.id);
            },
            child: Text(t.delete),
          ),
        ],
      ),
    );
  }
}
