import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/models/order_model.dart';
import '../cubit/orders_cubit.dart';
import '../widgets/order_card.dart';
import '../widgets/new_order_dialog.dart';

/// Orders screen — view Today or All orders, search, status management, create order.
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, ordersState) {
        return Column(
          children: [
            // ── Search & Actions Bar ──
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsivePadding.horizontal(context),
                vertical: 12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: t.searchOrders,
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      onChanged: (v) => setState(() => _searchQuery = v.trim().toLowerCase()),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    onPressed: () => _showNewOrderDialog(context),
                    icon: const Icon(Icons.add_shopping_cart),
                    label: Text(t.newOrder),
                  ),
                ],
              ),
            ),

            // ── Tabs ──
            TabBar(
              controller: _tabController,
              tabs: [
                Tab(text: '${t.todayTab} (${ordersState.todayOrders.length})'),
                Tab(text: '${t.allOrdersTab} (${ordersState.orders.length})'),
              ],
            ),

            const SizedBox(height: 8),

            // ── Tab Views ──
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildOrdersList(context, ordersState.todayOrders, t),
                  _buildOrdersList(context, ordersState.orders, t),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildOrdersList(BuildContext context, List<OrderModel> orders, AppLocalizations t) {
    List<OrderModel> filtered = orders;
    if (_searchQuery.isNotEmpty) {
      filtered = orders.where((o) {
        final idMatch = o.id.toLowerCase().contains(_searchQuery);
        final itemMatch = o.items.any((OrderItemModel item) => item.productName.toLowerCase().contains(_searchQuery));
        return idMatch || itemMatch;
      }).toList();
    }

    if (filtered.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.receipt_long_outlined,
              size: 80,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              t.noOrdersTodayYet,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            Text(
              t.tapNewOrderToCreateOne,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsivePadding.horizontal(context),
      ),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        return OrderCard(order: filtered[index]);
      },
    );
  }

  void _showNewOrderDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const NewOrderDialog(),
    );
  }
}
