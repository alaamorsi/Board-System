import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:board_system/core/core.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../orders/presentation/cubit/orders_cubit.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../widgets/summary_card.dart';
import '../widgets/daily_revenue_chart.dart';

/// Analytics screen — day/week/month summaries, 7d/30d revenue chart, and top-selling products.
class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  bool _show30Days = false;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final currency = context.watch<SettingsCubit>().state.currencyCode;

    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        final chartData = _show30Days ? state.dailyRevenueLastMonth : state.dailyRevenueLastWeek;

        return SingleChildScrollView(
          padding: ResponsivePadding.all(context),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                t.analytics,
                style: Theme.of(context).textTheme.headlineLarge,
              ),
              const SizedBox(height: 24),

              // ── Summary Cards ──
              ResponsiveGrid(
                childAspectRatio: 2.5,
                spacing: 16,
                children: [
                  SummaryCard(
                    title: t.todaysRevenue,
                    value: t.priceWithCurrency(state.todayRevenue.toStringAsFixed(2), currency),
                    subtitle: t.orderCount(state.todayOrders.length),
                    icon: Icons.today,
                    color: AppColors.primary,
                  ),
                  SummaryCard(
                    title: t.last7Days,
                    value: t.priceWithCurrency(
                      state.weekOrders.fold(0.0, (sum, o) => sum + o.totalPrice).toStringAsFixed(2),
                      currency,
                    ),
                    subtitle: t.orderCount(state.weekOrders.length),
                    icon: Icons.date_range,
                    color: AppColors.info,
                  ),
                  SummaryCard(
                    title: t.last30Days,
                    value: t.priceWithCurrency(state.monthRevenue.toStringAsFixed(2), currency),
                    subtitle: t.orderCount(state.monthOrders.length),
                    icon: Icons.calendar_month,
                    color: AppColors.success,
                  ),
                  SummaryCard(
                    title: t.avgDailyRevenue,
                    value: t.priceWithCurrency(state.avgDailyRevenue.toStringAsFixed(2), currency),
                    subtitle: t.last30DaysSubtitle,
                    icon: Icons.trending_up,
                    color: AppColors.warning,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // ── Daily Revenue Header & Toggle ──
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      _show30Days ? t.dailyRevenueLast30Days : t.dailyRevenueLast7Days,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  SegmentedButton<bool>(
                    segments: [
                      ButtonSegment<bool>(
                        value: false,
                        label: Text(t.show7DaysChart),
                        icon: const Icon(Icons.view_week),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        label: Text(t.show30DaysChart),
                        icon: const Icon(Icons.calendar_view_month),
                      ),
                    ],
                    selected: {_show30Days},
                    onSelectionChanged: (val) {
                      setState(() => _show30Days = val.first);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
              DailyRevenueChart(data: chartData),

              const SizedBox(height: 32),

              // ── Top Selling Products ──
              Text(
                t.topSellingProductsLast30Days,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              if (state.topSellingProducts.isEmpty)
                Card(
                  child: SizedBox(
                    width: double.infinity,
                    height: 100,
                    child: Center(
                      child: Text(
                        t.noSalesDataYet,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                )
              else
                Card(
                  child: Column(
                    children: state.topSellingProducts
                        .asMap()
                        .entries
                        .map(
                          (entry) => ListTile(
                            leading: CircleAvatar(
                              backgroundColor: Theme.of(context)
                                  .colorScheme
                                  .primary
                                  .withValues(alpha: 0.15),
                              child: Text(
                                '#${entry.key + 1}',
                                style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            title: Text(entry.value.key),
                            trailing: Text(
                              t.soldCount(entry.value.value),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
