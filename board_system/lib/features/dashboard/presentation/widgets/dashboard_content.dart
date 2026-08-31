import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../../../products/presentation/cubit/products_cubit.dart';
import '../../../orders/presentation/cubit/orders_cubit.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import 'dashboard_stat_card.dart';
import '../cubit/navigation_cubit.dart';
import '../../../../l10n/app_localizations.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        final productsState = context.watch<ProductsCubit>().state;
        final ordersState = context.watch<OrdersCubit>().state;
        final settingsState = context.watch<SettingsCubit>().state;
        final currency = settingsState.currencyCode;
        final threshold = settingsState.lowStockThreshold;
        final lowStockItems = productsState.lowStockProducts(threshold);
        final t = AppLocalizations.of(context)!;

        final isWide = MediaQuery.sizeOf(context).width > ScreenBreakpoints.tablet;

        return RefreshIndicator(
          onRefresh: () async {
            context.read<ProductsCubit>().loadData();
            context.read<OrdersCubit>().refresh();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: ResponsivePadding.all(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      t.welcomeBack,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  t.dashboardSubtitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                  ),
                ),

                const SizedBox(height: 32),

                // ── Summary Cards ──
                ResponsiveGrid(
                  childAspectRatio: isWide ? 2.5 : 2.0,
                  spacing: 16,
                  children: [
                    DashboardStatCard(
                      title: t.todaysOrders,
                      value: '${ordersState.todayOrders.length}',
                      icon: Icons.shopping_bag,
                      color: AppColors.primary,
                      diff: ordersState.todayOrders.length - ordersState.yesterdayOrders.length.toDouble(),
                      diffLabel: t.vsYesterday,
                    ),
                    DashboardStatCard(
                      title: t.todaysRevenue,
                      value: t.priceWithCurrency(ordersState.todayRevenue.toStringAsFixed(0), currency),
                      icon: Icons.attach_money,
                      color: AppColors.success,
                      diff: ordersState.todayRevenue - ordersState.yesterdayRevenue,
                      diffLabel: t.vsYesterday,
                    ),
                    DashboardStatCard(
                      title: t.lowStockItems,
                      value: '${lowStockItems.length}',
                      icon: Icons.warning_amber_rounded,
                      color: lowStockItems.isNotEmpty
                          ? AppColors.error
                          : AppColors.success,
                    ),
                    DashboardStatCard(
                      title: t.totalProducts,
                      value: '${productsState.products.length}',
                      icon: Icons.inventory_2,
                      color: AppColors.info,
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // ── Main Content Area ──
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < ScreenBreakpoints.tablet) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildLowStockAlerts(context, lowStockItems, t),
                          const SizedBox(height: 24),
                          _buildRecentOrders(context, ordersState, currency, t),
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 2,
                          child: _buildRecentOrders(context, ordersState, currency, t),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          flex: 1,
                          child: _buildLowStockAlerts(context, lowStockItems, t),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }


  Widget _buildRecentOrders(BuildContext context, OrdersState state, String currency, AppLocalizations t) {
    final recent = state.orders.take(5).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  t.recentOrders,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {
                    context.read<NavigationCubit>().goToOrders();
                  },
                  child: Text(t.viewAll),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (recent.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Text(t.noRecentOrders),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: recent.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final order = recent[index];
                  final time =
                      '${order.createdAt.hour.toString().padLeft(2, '0')}:${order.createdAt.minute.toString().padLeft(2, '0')}';
                  final shortId = order.id.length > 4 ? order.id.substring(order.id.length - 4) : order.id;
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(t.orderHash(shortId)),
                    subtitle: Text(t.orderItemsTime(order.items.length, time)),
                    trailing: Text(
                      t.priceWithCurrency(order.totalPrice.toStringAsFixed(2), currency),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLowStockAlerts(BuildContext context, List lowStockProducts, AppLocalizations t) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: AppColors.error),
                const SizedBox(width: 8),
                Text(
                  t.lowStockAlerts,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (lowStockProducts.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Text(t.allStockGood),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: lowStockProducts.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final product = lowStockProducts[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(product.name),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.error.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        t.itemsLeft(product.stockQuantity),
                        style: const TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
